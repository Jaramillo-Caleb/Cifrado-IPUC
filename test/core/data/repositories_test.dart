import 'package:cifrado_ipuc/core/data/database/app_database.dart';
import 'package:cifrado_ipuc/core/data/repositories/service_repository.dart';
import 'package:cifrado_ipuc/core/data/repositories/song_repository.dart';
import 'package:cifrado_ipuc/core/domain/domain.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

void main() {
  late AppDatabase db;
  late SongRepository songRepo;
  late ServiceRepository serviceRepo;
  const uuid = Uuid();

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    songRepo = SongRepository(db.songDao);
    serviceRepo = ServiceRepository(db.serviceDao);
  });

  tearDown(() async {
    await db.close();
  });

  Cancion buildSampleSong(String id, String titulo) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final l1Id = uuid.v4();
    final l2Id = uuid.v4();
    final p1Id = uuid.v4();
    final p2Id = uuid.v4();

    return Cancion(
      id: id,
      titulo: titulo,
      tonalidadRef: 'G',
      createdAt: now,
      updatedAt: now,
      lineas: [
        LineaEtiquetada(
          id: l1Id,
          cancionId: id,
          orden: 0,
          etiquetaSeccion: 'Intro',
          tipo: TipoLinea.instrumental,
          acordesInstr: [
            AcordeInstrumental(
              id: uuid.v4(),
              lineaId: l1Id,
              orden: 0,
              acorde: AcordeEbnf.parse('G'),
            ),
            AcordeInstrumental(
              id: uuid.v4(),
              lineaId: l1Id,
              orden: 1,
              acorde: AcordeEbnf.parse('D/F#'),
            ),
          ],
        ),
        LineaEtiquetada(
          id: l2Id,
          cancionId: id,
          orden: 1,
          etiquetaSeccion: 'Coro',
          tipo: TipoLinea.texto,
          palabras: [
            Palabra(id: p1Id, lineaId: l2Id, orden: 0, texto: 'Cuán'),
            Palabra(
              id: p2Id,
              lineaId: l2Id,
              orden: 1,
              texto: 'grande',
              ranura1: RanuraAcorde(
                id: uuid.v4(),
                palabraId: p2Id,
                posicion: 1,
                acorde: AcordeEbnf.parse('G'),
              ),
              ranura2: RanuraAcorde(
                id: uuid.v4(),
                palabraId: p2Id,
                posicion: 2,
                acorde: AcordeEbnf.parse('D'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  test(
    'guarda y recupera Cancion Base completa con líneas e ítems ordenados',
    () async {
      final songId = uuid.v4();
      final song = buildSampleSong(songId, 'Cuán Grande es Él');

      await songRepo.guardarCancion(song);
      final loaded = await songRepo.getCancion(songId);

      expect(loaded, isNotNull);
      expect(loaded!.titulo, 'Cuán Grande es Él');
      expect(loaded.lineas.length, 2);
      expect(loaded.lineas[0].esInstrumental(), isTrue);
      expect(loaded.lineas[0].acordesInstr.map((a) => a.acorde.formatear()), [
        'G',
        'D/F#',
      ]);
      expect(loaded.lineas[1].palabras[1].ranura1?.acorde.formatear(), 'G');
      expect(loaded.lineas[1].palabras[1].ranura2?.acorde.formatear(), 'D');
    },
  );

  test(
    'CIPUC-SEC-01: upsertRanuraAcorde actualiza ranura sin afectar otras',
    () async {
      final songId = uuid.v4();
      final song = buildSampleSong(songId, 'Alaba a Dios');
      await songRepo.guardarCancion(song);

      final palabra = song.lineas[1].palabras[0]; // 'Cuán'
      await songRepo.upsertRanuraAcorde(
        ranuraId: uuid.v4(),
        palabraId: palabra.id,
        posicion: 1,
        acorde: AcordeEbnf.parse('Em7'),
        cancionId: songId,
        updatedAt: song.updatedAt + 10,
      );

      final updated = await songRepo.getCancion(songId);
      expect(updated!.lineas[1].palabras[0].ranura1?.acorde.formatear(), 'Em7');
      expect(updated.lineas[1].palabras[1].ranura2?.acorde.formatear(), 'D');
    },
  );

  test(
    'CIPUC-SEC-03 / RF-04: borrado en cascada limpia Servicios sin huérfanos',
    () async {
      final songId = uuid.v4();
      final song = buildSampleSong(songId, 'Cuán Grande es Él');
      await songRepo.guardarCancion(song);

      final now = DateTime.now().millisecondsSinceEpoch;
      final srv1 = Servicio(
        id: uuid.v4(),
        nombre: 'Culto Dominical',
        createdAt: now,
        updatedAt: now,
      ).agregarCancion(itemId: uuid.v4(), cancion: song);

      final srv2 = Servicio(
        id: uuid.v4(),
        nombre: 'Vigilia de Alabanza',
        createdAt: now,
        updatedAt: now,
      ).agregarCancion(itemId: uuid.v4(), cancion: song);

      await serviceRepo.guardarServicio(srv1);
      await serviceRepo.guardarServicio(srv2);

      final afectados = await songRepo.obtenerNombresServiciosAfectados(songId);
      expect(afectados, ['Culto Dominical', 'Vigilia de Alabanza']);

      await songRepo.deleteCascade(songId);

      expect(await songRepo.getCancion(songId), isNull);
      final srv1After = await serviceRepo.getServicioConCanciones(srv1.id);
      expect(srv1After, isNotNull);
      expect(srv1After!.items, isEmpty);
    },
  );

  test(
    'RF-09 / RF-10: eliminar Servicio preserva Canciones y reordenar persiste',
    () async {
      final c1 = buildSampleSong(uuid.v4(), 'Canción A');
      final c2 = buildSampleSong(uuid.v4(), 'Canción B');
      await songRepo.guardarCancion(c1);
      await songRepo.guardarCancion(c2);

      final now = DateTime.now().millisecondsSinceEpoch;
      final srv =
          Servicio(
                id: uuid.v4(),
                nombre: 'Culto de Jóvenes',
                createdAt: now,
                updatedAt: now,
              )
              .agregarCancion(itemId: uuid.v4(), cancion: c1)
              .agregarCancion(itemId: uuid.v4(), cancion: c2);

      await serviceRepo.guardarServicio(srv);
      await serviceRepo.reordenar(srv, 1, 0);

      final loadedSrv = await serviceRepo.getServicioConCanciones(srv.id);
      expect(loadedSrv!.items.map((i) => i.cancionId), [c2.id, c1.id]);

      await serviceRepo.deleteServicio(srv.id);
      expect(await songRepo.getCancion(c1.id), isNotNull);
      expect(await songRepo.getCancion(c2.id), isNotNull);
    },
  );
}
