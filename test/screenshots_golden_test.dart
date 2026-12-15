import 'package:cifrado_ipuc/core/data/repositories/data_providers.dart';
import 'package:cifrado_ipuc/core/data/repositories/service_repository.dart';
import 'package:cifrado_ipuc/core/data/repositories/song_repository.dart';
import 'package:cifrado_ipuc/core/domain/domain.dart';
import 'package:cifrado_ipuc/core/theme/app_theme.dart';
import 'package:cifrado_ipuc/features/editor/presentation/editor_dual_page.dart';
import 'package:cifrado_ipuc/features/services/presentation/servicios_page.dart';
import 'package:cifrado_ipuc/features/services/presentation/tarjetas_live_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_screenshot/golden_screenshot.dart';
import 'package:uuid/uuid.dart';

const _androidPhone = ScreenshotDevice(
  platform: TargetPlatform.android,
  resolution: Size(1080, 2340),
  pixelRatio: 2.75,
  goldenSubFolder: 'screenshots/',
  frameBuilder: ScreenshotFrame.androidPhone,
);

class _MockSongRepo implements SongRepository {
  _MockSongRepo(this.songs);
  final List<Cancion> songs;

  @override
  Stream<List<Cancion>> watchCanciones() async* {
    yield songs;
  }

  @override
  Stream<Cancion?> watchCancion(String id) async* {
    yield await getCancion(id);
  }

  @override
  Future<Cancion?> getCancion(String id) async {
    for (final s in songs) {
      if (s.id == id) return s;
    }
    return null;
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

  @override
  Future<List<String>> obtenerNombresServiciosAfectados(
    String cancionId,
  ) async => const [];

  @override
  Future<int> contarServicios(String cancionId) async => 0;

  @override
  Future<void> deleteCascade(String cancionId) async {}
}

class _MockServiceRepo implements ServiceRepository {
  _MockServiceRepo(this.servicios);
  final List<Servicio> servicios;

  @override
  Stream<List<Servicio>> watchServicios() async* {
    yield servicios;
  }

  @override
  Stream<Servicio?> watchServicioConCanciones(String servicioId) async* {
    yield await getServicioConCanciones(servicioId);
  }

  @override
  Future<Servicio?> getServicioConCanciones(String servicioId) async {
    for (final s in servicios) {
      if (s.id == servicioId) return s;
    }
    return null;
  }

  @override
  Future<void> guardarServicio(Servicio servicio) async {}

  @override
  Future<void> reordenar(Servicio servicio, int oldIdx, int newIdx) async {}

  @override
  Future<void> deleteServicio(String servicioId) async {}
}

Cancion _sampleSong(Uuid uuid) {
  final now = DateTime.now().millisecondsSinceEpoch;
  final songId = uuid.v4();
  final lIntro = uuid.v4();
  final l1 = uuid.v4();
  final l2 = uuid.v4();

  final pMi = uuid.v4();
  final pCorazon = uuid.v4();
  final pCuan = uuid.v4();
  final pGrande = uuid.v4();
  final pEs = uuid.v4();

  return Cancion(
    id: songId,
    titulo: 'Cuán Grande es Él',
    tonalidadRef: 'G',
    createdAt: now,
    updatedAt: now,
    lineas: [
      LineaEtiquetada(
        id: lIntro,
        cancionId: songId,
        orden: 0,
        etiquetaSeccion: 'Intro',
        tipo: TipoLinea.instrumental,
        acordesInstr: [
          AcordeInstrumental(
            id: uuid.v4(),
            lineaId: lIntro,
            orden: 0,
            acorde: AcordeEbnf.parse('G'),
          ),
          AcordeInstrumental(
            id: uuid.v4(),
            lineaId: lIntro,
            orden: 1,
            acorde: AcordeEbnf.parse('D/F#'),
          ),
          AcordeInstrumental(
            id: uuid.v4(),
            lineaId: lIntro,
            orden: 2,
            acorde: AcordeEbnf.parse('Em7'),
          ),
          AcordeInstrumental(
            id: uuid.v4(),
            lineaId: lIntro,
            orden: 3,
            acorde: AcordeEbnf.parse('C'),
          ),
        ],
      ),
      LineaEtiquetada(
        id: l1,
        cancionId: songId,
        orden: 1,
        etiquetaSeccion: 'Coro',
        tipo: TipoLinea.texto,
        palabras: [
          Palabra(
            id: pMi,
            lineaId: l1,
            orden: 0,
            texto: 'Mi',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pMi,
              posicion: 1,
              acorde: AcordeEbnf.parse('G'),
            ),
          ),
          Palabra(
            id: pCorazon,
            lineaId: l1,
            orden: 1,
            texto: 'corazón',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pCorazon,
              posicion: 1,
              acorde: AcordeEbnf.parse('D/F#'),
            ),
          ),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 2, texto: 'entona'),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 3, texto: 'la'),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 4, texto: 'canción'),
        ],
      ),
      LineaEtiquetada(
        id: l2,
        cancionId: songId,
        orden: 2,
        etiquetaSeccion: 'Coro',
        tipo: TipoLinea.texto,
        palabras: [
          Palabra(
            id: pCuan,
            lineaId: l2,
            orden: 0,
            texto: 'Cuán',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pCuan,
              posicion: 1,
              acorde: AcordeEbnf.parse('G'),
            ),
          ),
          Palabra(
            id: pGrande,
            lineaId: l2,
            orden: 1,
            texto: 'grande',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pGrande,
              posicion: 1,
              acorde: AcordeEbnf.parse('G'),
            ),
            ranura2: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pGrande,
              posicion: 2,
              acorde: AcordeEbnf.parse('D'),
            ),
          ),
          Palabra(
            id: pEs,
            lineaId: l2,
            orden: 2,
            texto: 'es',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pEs,
              posicion: 1,
              acorde: AcordeEbnf.parse('Em7'),
            ),
          ),
          Palabra(id: uuid.v4(), lineaId: l2, orden: 3, texto: 'Él'),
        ],
      ),
    ],
  );
}

void main() {
  const uuid = Uuid();

  testGoldens('Genera captura: Servicios', (tester) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final song = _sampleSong(uuid);
    final srv1 = Servicio(
      id: uuid.v4(),
      nombre: 'Culto Dominical',
      createdAt: now,
      updatedAt: now,
      items: [
        for (var i = 0; i < 5; i++)
          ServicioItem(
            id: uuid.v4(),
            servicioId: 's1',
            cancionId: song.id,
            orden: i,
          ),
      ],
    );
    final srv2 = Servicio(
      id: uuid.v4(),
      nombre: 'Vigilia de Alabanza',
      createdAt: now - 86400000 * 3,
      updatedAt: now - 86400000 * 3,
      items: [
        for (var i = 0; i < 8; i++)
          ServicioItem(
            id: uuid.v4(),
            servicioId: 's2',
            cancionId: song.id,
            orden: i,
          ),
      ],
    );
    final srv3 = Servicio(
      id: uuid.v4(),
      nombre: 'Culto de Jóvenes',
      createdAt: now - 86400000 * 7,
      updatedAt: now - 86400000 * 7,
      items: [
        for (var i = 0; i < 4; i++)
          ServicioItem(
            id: uuid.v4(),
            servicioId: 's3',
            cancionId: song.id,
            orden: i,
          ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          serviceRepositoryProvider.overrideWithValue(
            _MockServiceRepo([srv1, srv2, srv3]),
          ),
        ],
        child: ScreenshotApp(
          device: _androidPhone,
          home: Theme(
            data: AppTheme.light(),
            child: Scaffold(
              body: const ServiciosPage(),
              bottomNavigationBar: DecoratedBox(
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: NavigationBar(
                  selectedIndex: 0,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.layers_outlined),
                      selectedIcon: Icon(Icons.layers),
                      label: 'Servicios',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.music_note_outlined),
                      selectedIcon: Icon(Icons.music_note),
                      label: 'Canciones',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.loadAssets();
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../docs/screenshots/servicios.png'),
    );
  });

  testGoldens('Genera captura: Editor Dual (Modo Acordes)', (tester) async {
    final song = _sampleSong(uuid);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          songRepositoryProvider.overrideWithValue(_MockSongRepo([song])),
        ],
        child: ScreenshotApp(
          device: _androidPhone,
          home: Theme(
            data: AppTheme.light(),
            child: EditorDualPage(cancionId: song.id),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.text('Modo Acordes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('grande'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ranura 2'));
    await tester.pumpAndSettle();

    await tester.loadAssets();
    await tester.pump();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../docs/screenshots/editor.png'),
    );
  });

  testGoldens('Genera captura: Tarjetas en Vivo', (tester) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final song = _sampleSong(uuid);
    final srv = Servicio(
      id: uuid.v4(),
      nombre: 'Culto Dominical',
      createdAt: now,
      updatedAt: now,
      items: [
        for (var i = 0; i < 5; i++)
          ServicioItem(
            id: uuid.v4(),
            servicioId: 's1',
            cancionId: song.id,
            orden: i,
            cancion: song,
          ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          serviceRepositoryProvider.overrideWithValue(_MockServiceRepo([srv])),
        ],
        child: ScreenshotApp(
          device: _androidPhone,
          home: Theme(
            data: AppTheme.light(),
            child: TarjetasLivePage(servicioId: srv.id),
          ),
        ),
      ),
    );

    await tester.loadAssets();
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../docs/screenshots/tarjetas.png'),
    );
  });
}
