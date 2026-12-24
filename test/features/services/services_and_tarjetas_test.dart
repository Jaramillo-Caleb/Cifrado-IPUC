import 'dart:async';

import 'package:cifrado_ipuc/core/data/repositories/data_providers.dart';
import 'package:cifrado_ipuc/core/data/repositories/service_repository.dart';
import 'package:cifrado_ipuc/core/domain/domain.dart';
import 'package:cifrado_ipuc/core/theme/app_theme.dart';
import 'package:cifrado_ipuc/features/services/presentation/servicios_page.dart';
import 'package:cifrado_ipuc/features/services/presentation/tarjetas_live_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

import 'package:cifrado_ipuc/core/data/database/app_database.dart';
import 'package:cifrado_ipuc/core/data/repositories/song_repository.dart';
import 'package:cifrado_ipuc/features/editor/presentation/editor_dual_page.dart';
import 'package:drift/native.dart';

class _FakeServiceRepository implements ServiceRepository {
  _FakeServiceRepository(List<Servicio> initial)
    : _servicios = List.of(initial);

  final List<Servicio> _servicios;
  final _listCtrl = StreamController<List<Servicio>>.broadcast();
  final _detailCtrl = StreamController<Servicio?>.broadcast();

  void dispose() {
    _listCtrl.close();
    _detailCtrl.close();
  }

  @override
  Stream<List<Servicio>> watchServicios() async* {
    yield List.unmodifiable(_servicios);
    yield* _listCtrl.stream;
  }

  @override
  Stream<Servicio?> watchServicioConCanciones(String servicioId) async* {
    yield await getServicioConCanciones(servicioId);
    yield* _detailCtrl.stream.where((s) => s == null || s.id == servicioId);
  }

  @override
  Future<Servicio?> getServicioConCanciones(String servicioId) async {
    for (final s in _servicios) {
      if (s.id == servicioId) return s;
    }
    return null;
  }

  @override
  Future<void> guardarServicio(Servicio servicio) async {
    final idx = _servicios.indexWhere((s) => s.id == servicio.id);
    if (idx >= 0) {
      _servicios[idx] = servicio;
    } else {
      _servicios.insert(0, servicio);
    }
    _listCtrl.add(List.unmodifiable(_servicios));
    _detailCtrl.add(servicio);
  }

  @override
  Future<void> reordenar(Servicio servicio, int oldIdx, int newIdx) async {
    await guardarServicio(servicio.reordenar(oldIdx, newIdx));
  }

  @override
  Future<void> deleteServicio(String servicioId) async {
    _servicios.removeWhere((s) => s.id == servicioId);
    _listCtrl.add(List.unmodifiable(_servicios));
    _detailCtrl.add(null);
  }
}

Cancion _buildSong(Uuid uuid, String titulo, String acorde, String palabra) {
  final now = DateTime.now().millisecondsSinceEpoch;
  final songId = uuid.v4();
  final introId = uuid.v4();
  final coroId = uuid.v4();
  final palId = uuid.v4();

  return Cancion(
    id: songId,
    titulo: titulo,
    tonalidadRef: acorde,
    createdAt: now,
    updatedAt: now,
    lineas: [
      LineaEtiquetada(
        id: introId,
        cancionId: songId,
        orden: 0,
        etiquetaSeccion: 'Intro',
        tipo: TipoLinea.instrumental,
        acordesInstr: [
          AcordeInstrumental(
            id: uuid.v4(),
            lineaId: introId,
            orden: 0,
            acorde: AcordeEbnf.parse(acorde),
          ),
        ],
      ),
      LineaEtiquetada(
        id: coroId,
        cancionId: songId,
        orden: 1,
        etiquetaSeccion: 'Coro',
        tipo: TipoLinea.texto,
        palabras: [
          Palabra(
            id: palId,
            lineaId: coroId,
            orden: 0,
            texto: palabra,
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: palId,
              posicion: 1,
              acorde: AcordeEbnf.parse(acorde),
            ),
          ),
        ],
      ),
    ],
  );
}

void main() {
  const uuid = Uuid();

  testWidgets(
    'HU-09 / OBS-01: ServiciosPage crea, renombra y elimina servicio',
    (tester) async {
      final fakeSrvRepo = _FakeServiceRepository(const []);
      addTearDown(fakeSrvRepo.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [serviceRepositoryProvider.overrideWithValue(fakeSrvRepo)],
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const ServiciosPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Aún no tienes servicios'), findsOneWidget);

      // 1. Crear servicio
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Vigilia de Alabanza');
      await tester.tap(find.widgetWithText(FilledButton, 'Crear'));
      await tester.pumpAndSettle();

      // Regresar del editor abierto automáticamente
      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(find.text('Vigilia de Alabanza'), findsOneWidget);
      expect(find.text('0 canciones · Hoy'), findsOneWidget);

      // 2. Renombrar servicio (OBS-01)
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Renombrar'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Vigilia Juvenil');
      await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      expect(find.text('Vigilia Juvenil'), findsOneWidget);
      expect(find.text('Vigilia de Alabanza'), findsNothing);

      // 3. Eliminar servicio
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Eliminar'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
      await tester.pumpAndSettle();

      expect(find.text('Vigilia Juvenil'), findsNothing);
      expect(find.text('Aún no tienes servicios'), findsOneWidget);
    },
  );

  testWidgets(
    'CIPUC-SEC-02 / HU-11 / HU-12: Swipe entre tarjetas, 4 modos y salto directo',
    (tester) async {
      final c1 = _buildSong(uuid, 'Alaba a Dios', 'G', 'Aleluya');
      final c2 = _buildSong(uuid, 'Cuán Grande es Él', 'C', 'Grande');
      final c3 = _buildSong(uuid, 'Hay un Nombre', 'D', 'Cristo');
      final now = DateTime.now().millisecondsSinceEpoch;

      final srv =
          Servicio(
                id: uuid.v4(),
                nombre: 'Culto Dominical',
                createdAt: now,
                updatedAt: now,
              )
              .agregarCancion(itemId: uuid.v4(), cancion: c1)
              .agregarCancion(itemId: uuid.v4(), cancion: c2)
              .agregarCancion(itemId: uuid.v4(), cancion: c3);

      final fakeSrvRepo = _FakeServiceRepository([srv]);
      addTearDown(fakeSrvRepo.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [serviceRepositoryProvider.overrideWithValue(fakeSrvRepo)],
          child: MaterialApp(
            theme: AppTheme.light(),
            home: TarjetasLivePage(servicioId: srv.id),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Inicia en tarjeta 1 / 3 en modo Letra + acordes
      expect(find.text('1 / 3'), findsOneWidget);
      expect(find.text('Alaba a Dios'), findsOneWidget);
      expect(find.text('Aleluya'), findsOneWidget);
      expect(find.text('G'), findsWidgets);

      // Swipe hacia tarjeta 2 / 3
      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(find.text('2 / 3'), findsOneWidget);
      expect(find.text('Cuán Grande es Él'), findsOneWidget);
      expect(find.text('Grande'), findsOneWidget);

      // Cambiar a Solo letra (oculta acordes y sección [Intro])
      await tester.tap(find.text('Letra + acordes'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Solo letra'));
      await tester.pumpAndSettle();
      expect(find.text('Grande'), findsOneWidget);
      expect(find.text('C'), findsNothing);

      // Cambiar a Solo acordes (oculta letra, conserva [Intro] y acorde C)
      await tester.tap(find.text('Solo letra'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Solo acordes'));
      await tester.pumpAndSettle();
      expect(find.text('Grande'), findsNothing);
      expect(find.text('C'), findsWidgets);

      // Cambiar a Solo títulos (sin tonalidad) y saltar a canción 3
      await tester.tap(find.text('Solo acordes'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Solo títulos'));
      await tester.pumpAndSettle();

      expect(find.text('1. Alaba a Dios'), findsOneWidget);
      expect(find.text('2. Cuán Grande es Él'), findsOneWidget);
      expect(find.text('3. Hay un Nombre'), findsOneWidget);

      await tester.tap(find.text('3. Hay un Nombre'));
      await tester.pumpAndSettle();

      // Regresa al modo previo (Solo acordes) en la tarjeta 3 / 3
      expect(find.text('3 / 3'), findsOneWidget);
      expect(find.text('D'), findsWidgets);

      // Volver a Letra + acordes muestra la letra intacta de la canción 3
      await tester.tap(find.text('Solo acordes'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Letra + acordes'));
      await tester.pumpAndSettle();
      expect(find.text('Cristo'), findsOneWidget);
    },
  );

  testWidgets(
    'OBS-04 / RF-03: editar Canción Base en EditorDualPage propaga cambios a TarjetasLivePage',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final songRepo = SongRepository(db.songDao);
      final srvRepo = ServiceRepository(db.serviceDao);

      final song = _buildSong(uuid, 'Cántico Antiguo', 'G', 'Aleluya');
      await songRepo.guardarCancion(song);

      final now = DateTime.now().millisecondsSinceEpoch;
      final srv = Servicio(
        id: uuid.v4(),
        nombre: 'Culto Dominical',
        createdAt: now,
        updatedAt: now,
      ).agregarCancion(itemId: uuid.v4(), cancion: song);
      await srvRepo.guardarServicio(srv);

      final navKey = GlobalKey<NavigatorState>();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            navigatorKey: navKey,
            theme: AppTheme.light(),
            home: TarjetasLivePage(servicioId: srv.id),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Cántico Antiguo'), findsOneWidget);
      expect(find.text('Aleluya'), findsOneWidget);

      // Navegamos al EditorDualPage para modificar la Canción Base
      unawaited(
        navKey.currentState!.push(
          MaterialPageRoute<void>(
            builder: (_) => EditorDualPage(cancionId: song.id),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Título de la canción'),
        'Cántico Renovado',
      );
      await tester.enterText(
        find.widgetWithText(
          TextField,
          'Escribe o pega la letra de esta sección...',
        ),
        'Gloria',
      );
      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      // Al volver a TarjetasLivePage, el stream reactivo refleja los cambios
      expect(find.text('Cántico Renovado'), findsOneWidget);
      expect(find.text('Gloria'), findsOneWidget);
      expect(find.text('Cántico Antiguo'), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
}
