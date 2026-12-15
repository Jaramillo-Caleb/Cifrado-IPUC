import 'dart:async';

import 'package:cifrado_ipuc/core/data/repositories/data_providers.dart';
import 'package:cifrado_ipuc/core/data/repositories/song_repository.dart';
import 'package:cifrado_ipuc/core/domain/domain.dart';
import 'package:cifrado_ipuc/core/theme/app_theme.dart';
import 'package:cifrado_ipuc/core/widgets/song_content_view.dart';
import 'package:cifrado_ipuc/features/songs/presentation/biblioteca_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

class _FakeSongRepository implements SongRepository {
  _FakeSongRepository({
    required List<Cancion> initialSongs,
    required this.serviciosAfectadosBySong,
  }) : _songs = List.of(initialSongs);

  final List<Cancion> _songs;
  final Map<String, List<String>> serviciosAfectadosBySong;
  final _controller = StreamController<List<Cancion>>.broadcast();

  void dispose() => _controller.close();

  @override
  Stream<List<Cancion>> watchCanciones() async* {
    yield List.unmodifiable(_songs);
    yield* _controller.stream;
  }

  @override
  Future<List<String>> obtenerNombresServiciosAfectados(
    String cancionId,
  ) async {
    return serviciosAfectadosBySong[cancionId] ?? const [];
  }

  @override
  Future<int> contarServicios(String cancionId) async =>
      (await obtenerNombresServiciosAfectados(cancionId)).length;

  @override
  Future<void> deleteCascade(String cancionId) async {
    _songs.removeWhere((s) => s.id == cancionId);
    _controller.add(List.unmodifiable(_songs));
  }

  @override
  Future<Cancion?> getCancion(String id) async {
    for (final s in _songs) {
      if (s.id == id) return s;
    }
    return null;
  }

  @override
  Stream<Cancion?> watchCancion(String id) async* {
    yield await getCancion(id);
  }

  @override
  Future<void> guardarCancion(Cancion cancion) async {}

  @override
  Future<void> upsertRanuraAcorde({
    required String ranuraId,
    required String palabraId,
    required int posicion,
    required AcordeEbnf acorde,
    required String cancionId,
    required int updatedAt,
  }) async {}

  @override
  Future<void> deleteRanuraAcorde({
    required String palabraId,
    required int posicion,
    required String cancionId,
    required int updatedAt,
  }) async {}

  @override
  Future<void> replaceAcordesInstrumentales({
    required String lineaId,
    required List<AcordeInstrumental> acordes,
    required String cancionId,
    required int updatedAt,
  }) async {}
}

void main() {
  const uuid = Uuid();

  testWidgets('RNF-05: 2 ranuras en pantalla de 320 dp sin desbordamiento', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final songId = uuid.v4();
    final lineId = uuid.v4();
    final p1 = uuid.v4();
    final p2 = uuid.v4();
    final now = DateTime.now().millisecondsSinceEpoch;

    final song = Cancion(
      id: songId,
      titulo: 'Cuán Grande es Él',
      createdAt: now,
      updatedAt: now,
      lineas: [
        LineaEtiquetada(
          id: lineId,
          cancionId: songId,
          orden: 0,
          etiquetaSeccion: 'Coro',
          tipo: TipoLinea.texto,
          palabras: [
            Palabra(id: p1, lineaId: lineId, orden: 0, texto: 'Cuán'),
            Palabra(
              id: p2,
              lineaId: lineId,
              orden: 1,
              texto: 'misericordiosamente',
              ranura1: RanuraAcorde(
                id: uuid.v4(),
                palabraId: p2,
                posicion: 1,
                acorde: AcordeEbnf.parse('Bbmaj7/F'),
              ),
              ranura2: RanuraAcorde(
                id: uuid.v4(),
                palabraId: p2,
                posicion: 2,
                acorde: AcordeEbnf.parse('C#7sus4/G#'),
              ),
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: SongContentView(
              cancion: song,
              modoVista: ModoVista.letraAcordes,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Bbmaj7/F'), findsOneWidget);
    expect(find.text('C#7sus4/G#'), findsOneWidget);
    expect(find.text('misericordiosamente'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('HU-04 / CIPUC-SEC-03: alerta de Servicios afectados y borrado', (
    tester,
  ) async {
    final songId = uuid.v4();
    final lineId = uuid.v4();
    final now = DateTime.now().millisecondsSinceEpoch;

    final song = Cancion(
      id: songId,
      titulo: 'Cuán Grande es Él',
      createdAt: now,
      updatedAt: now,
      lineas: [
        LineaEtiquetada(
          id: lineId,
          cancionId: songId,
          orden: 0,
          etiquetaSeccion: 'Coro',
          tipo: TipoLinea.texto,
          palabras: [
            Palabra(id: uuid.v4(), lineaId: lineId, orden: 0, texto: 'Aleluya'),
          ],
        ),
      ],
    );

    final fakeRepo = _FakeSongRepository(
      initialSongs: [song],
      serviciosAfectadosBySong: {
        songId: ['Culto Dominical', 'Vigilia de Alabanza'],
      },
    );
    addTearDown(fakeRepo.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [songRepositoryProvider.overrideWithValue(fakeRepo)],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: BibliotecaPage(onCreateSong: () {}, onEditSong: (_) {}),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Cuán Grande es Él'), findsOneWidget);
    expect(find.text('1 sección'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();

    expect(find.text('¿Eliminar canción?'), findsOneWidget);
    expect(find.textContaining('Culto Dominical'), findsOneWidget);
    expect(find.textContaining('Vigilia de Alabanza'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();

    expect(find.text('Cuán Grande es Él'), findsNothing);
    expect(find.text('Tu biblioteca está vacía'), findsOneWidget);
  });
}
