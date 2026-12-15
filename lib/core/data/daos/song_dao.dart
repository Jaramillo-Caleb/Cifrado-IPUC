import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../database/app_database.dart';
import '../database/tables.dart';

part 'song_dao.g.dart';

@DriftAccessor(
  tables: [
    Canciones,
    LineasEtiquetadas,
    Palabras,
    RanurasAcorde,
    AcordesInstrumentales,
    Servicios,
    ServicioItems,
  ],
)
class SongDao extends DatabaseAccessor<AppDatabase> with _$SongDaoMixin {
  SongDao(super.db);

  /// Observa todas las Canciones Base ordenadas alfabéticamente por título,
  /// incluyendo sus líneas para calcular la cantidad de secciones en Biblioteca.
  Stream<List<Cancion>> watchAllSongs() {
    final trigger = customSelect(
      'SELECT id FROM cancion',
      readsFrom: {canciones, lineasEtiquetadas},
    ).watch();

    return trigger.asyncMap((_) => getAllSongsSummary());
  }

  Future<List<Cancion>> getAllSongsSummary() async {
    final songRows = await (select(
      canciones,
    )..orderBy([(t) => OrderingTerm.asc(t.titulo)])).get();
    if (songRows.isEmpty) return const [];

    final lineRows = await (select(
      lineasEtiquetadas,
    )..orderBy([(t) => OrderingTerm.asc(t.orden)])).get();

    final linesBySong = <String, List<LineaEtiquetada>>{};
    for (final row in lineRows) {
      linesBySong
          .putIfAbsent(row.cancionId, () => [])
          .add(
            LineaEtiquetada(
              id: row.id,
              cancionId: row.cancionId,
              orden: row.orden,
              etiquetaSeccion: row.etiquetaSeccion,
              tipo: TipoLinea.fromDb(row.tipo),
            ),
          );
    }

    return [
      for (final s in songRows)
        Cancion(
          id: s.id,
          titulo: s.titulo,
          tonalidadRef: s.tonalidadRef,
          escala: EscalaPreferida.fromDb(s.escalaPreferida),
          createdAt: s.createdAt,
          updatedAt: s.updatedAt,
          lineas: linesBySong[s.id] ?? const [],
        ),
    ];
  }

  /// Observa una Canción Base completa con todas sus líneas, palabras, ranuras
  /// e instrumentales. Se dispara ante cambios en cualquiera de las 5 tablas.
  Stream<Cancion?> watchSongById(String cancionId) {
    final trigger = customSelect(
      'SELECT id FROM cancion WHERE id = ?',
      variables: [Variable.withString(cancionId)],
      readsFrom: {
        canciones,
        lineasEtiquetadas,
        palabras,
        ranurasAcorde,
        acordesInstrumentales,
      },
    ).watch();

    return trigger.asyncMap((_) => getSongById(cancionId));
  }

  Future<Cancion?> getSongById(String cancionId) async {
    final songRow = await (select(
      canciones,
    )..where((t) => t.id.equals(cancionId))).getSingleOrNull();
    if (songRow == null) return null;

    final lineRows =
        await (select(lineasEtiquetadas)
              ..where((t) => t.cancionId.equals(cancionId))
              ..orderBy([(t) => OrderingTerm.asc(t.orden)]))
            .get();

    if (lineRows.isEmpty) {
      return Cancion(
        id: songRow.id,
        titulo: songRow.titulo,
        tonalidadRef: songRow.tonalidadRef,
        escala: EscalaPreferida.fromDb(songRow.escalaPreferida),
        createdAt: songRow.createdAt,
        updatedAt: songRow.updatedAt,
      );
    }

    final lineIds = [for (final l in lineRows) l.id];

    final wordRows =
        await (select(palabras)
              ..where((t) => t.lineaId.isIn(lineIds))
              ..orderBy([(t) => OrderingTerm.asc(t.orden)]))
            .get();

    final wordIds = [for (final w in wordRows) w.id];
    final slotRows = wordIds.isEmpty
        ? const <RanuraAcordeRow>[]
        : await (select(
            ranurasAcorde,
          )..where((t) => t.palabraId.isIn(wordIds))).get();

    final instrRows =
        await (select(acordesInstrumentales)
              ..where((t) => t.lineaId.isIn(lineIds))
              ..orderBy([(t) => OrderingTerm.asc(t.orden)]))
            .get();

    final slotsByWord = <String, List<RanuraAcorde>>{};
    for (final r in slotRows) {
      slotsByWord
          .putIfAbsent(r.palabraId, () => [])
          .add(
            RanuraAcorde(
              id: r.id,
              palabraId: r.palabraId,
              posicion: r.posicion,
              acorde: AcordeEbnf.parse(r.acordeEbnf),
            ),
          );
    }

    final wordsByLine = <String, List<Palabra>>{};
    for (final w in wordRows) {
      final slots = slotsByWord[w.id] ?? const [];
      RanuraAcorde? r1;
      RanuraAcorde? r2;
      for (final s in slots) {
        if (s.posicion == 1) r1 = s;
        if (s.posicion == 2) r2 = s;
      }
      wordsByLine
          .putIfAbsent(w.lineaId, () => [])
          .add(
            Palabra(
              id: w.id,
              lineaId: w.lineaId,
              orden: w.orden,
              texto: w.texto,
              ranura1: r1,
              ranura2: r2,
            ),
          );
    }

    final instrByLine = <String, List<AcordeInstrumental>>{};
    for (final a in instrRows) {
      instrByLine
          .putIfAbsent(a.lineaId, () => [])
          .add(
            AcordeInstrumental(
              id: a.id,
              lineaId: a.lineaId,
              orden: a.orden,
              acorde: AcordeEbnf.parse(a.acordeEbnf),
            ),
          );
    }

    final lineas = [
      for (final l in lineRows)
        LineaEtiquetada(
          id: l.id,
          cancionId: l.cancionId,
          orden: l.orden,
          etiquetaSeccion: l.etiquetaSeccion,
          tipo: TipoLinea.fromDb(l.tipo),
          palabras: wordsByLine[l.id] ?? const [],
          acordesInstr: instrByLine[l.id] ?? const [],
        ),
    ];

    return Cancion(
      id: songRow.id,
      titulo: songRow.titulo,
      tonalidadRef: songRow.tonalidadRef,
      escala: EscalaPreferida.fromDb(songRow.escalaPreferida),
      createdAt: songRow.createdAt,
      updatedAt: songRow.updatedAt,
      lineas: lineas,
    );
  }

  /// Guarda o actualiza una Canción Base completa en una transacción atómica (RNF-02).
  Future<void> guardarCancion(Cancion cancion) {
    return transaction(() async {
      await into(canciones).insertOnConflictUpdate(
        CancionesCompanion.insert(
          id: cancion.id,
          titulo: cancion.titulo,
          tonalidadRef: Value(cancion.tonalidadRef),
          escalaPreferida: Value(cancion.escala.dbValue),
          createdAt: cancion.createdAt,
          updatedAt: cancion.updatedAt,
        ),
      );

      // Reemplaza la estructura de líneas de la canción (cascada borra palabras/ranuras/instr)
      await (delete(
        lineasEtiquetadas,
      )..where((t) => t.cancionId.equals(cancion.id))).go();

      if (cancion.lineas.isEmpty) return;

      await batch((b) {
        b.insertAll(lineasEtiquetadas, [
          for (final l in cancion.lineas)
            LineasEtiquetadasCompanion.insert(
              id: l.id,
              cancionId: cancion.id,
              orden: l.orden,
              etiquetaSeccion: l.etiquetaSeccion,
              tipo: l.tipo.dbValue,
            ),
        ]);

        final palabrasCompanions = <PalabrasCompanion>[];
        final ranurasCompanions = <RanurasAcordeCompanion>[];
        final instrCompanions = <AcordesInstrumentalesCompanion>[];

        for (final l in cancion.lineas) {
          for (final p in l.palabras) {
            palabrasCompanions.add(
              PalabrasCompanion.insert(
                id: p.id,
                lineaId: l.id,
                orden: p.orden,
                texto: p.texto,
              ),
            );
            if (p.ranura1 != null) {
              ranurasCompanions.add(
                RanurasAcordeCompanion.insert(
                  id: p.ranura1!.id,
                  palabraId: p.id,
                  posicion: 1,
                  acordeEbnf: p.ranura1!.acorde.formatear(),
                ),
              );
            }
            if (p.ranura2 != null) {
              ranurasCompanions.add(
                RanurasAcordeCompanion.insert(
                  id: p.ranura2!.id,
                  palabraId: p.id,
                  posicion: 2,
                  acordeEbnf: p.ranura2!.acorde.formatear(),
                ),
              );
            }
          }

          for (final a in l.acordesInstr) {
            instrCompanions.add(
              AcordesInstrumentalesCompanion.insert(
                id: a.id,
                lineaId: l.id,
                orden: a.orden,
                acordeEbnf: a.acorde.formatear(),
              ),
            );
          }
        }

        if (palabrasCompanions.isNotEmpty) {
          b.insertAll(palabras, palabrasCompanions);
        }
        if (ranurasCompanions.isNotEmpty) {
          b.insertAll(ranurasAcorde, ranurasCompanions);
        }
        if (instrCompanions.isNotEmpty) {
          b.insertAll(acordesInstrumentales, instrCompanions);
        }
      });
    });
  }

  /// Inserta o actualiza atómicamente una Ranura de Anclaje (CIPUC-SEC-01).
  Future<void> upsertRanuraAcorde({
    required String ranuraId,
    required String palabraId,
    required int posicion,
    required AcordeEbnf acorde,
    required String cancionId,
    required int updatedAt,
  }) {
    return transaction(() async {
      final existing =
          await (select(ranurasAcorde)..where(
                (t) =>
                    t.palabraId.equals(palabraId) & t.posicion.equals(posicion),
              ))
              .getSingleOrNull();

      if (existing != null) {
        await (update(
          ranurasAcorde,
        )..where((t) => t.id.equals(existing.id))).write(
          RanurasAcordeCompanion(acordeEbnf: Value(acorde.formatear())),
        );
      } else {
        await into(ranurasAcorde).insert(
          RanurasAcordeCompanion.insert(
            id: ranuraId,
            palabraId: palabraId,
            posicion: posicion,
            acordeEbnf: acorde.formatear(),
          ),
        );
      }

      await (update(canciones)..where((t) => t.id.equals(cancionId))).write(
        CancionesCompanion(updatedAt: Value(updatedAt)),
      );
    });
  }

  /// Elimina el acorde anclado en una ranura específica (1 o 2).
  Future<void> deleteRanuraAcorde({
    required String palabraId,
    required int posicion,
    required String cancionId,
    required int updatedAt,
  }) {
    return transaction(() async {
      await (delete(ranurasAcorde)..where(
            (t) => t.palabraId.equals(palabraId) & t.posicion.equals(posicion),
          ))
          .go();

      await (update(canciones)..where((t) => t.id.equals(cancionId))).write(
        CancionesCompanion(updatedAt: Value(updatedAt)),
      );
    });
  }

  /// Reemplaza los acordes de una Línea Instrumental pura.
  Future<void> replaceAcordesInstrumentales({
    required String lineaId,
    required List<AcordeInstrumental> acordes,
    required String cancionId,
    required int updatedAt,
  }) {
    return transaction(() async {
      await (delete(
        acordesInstrumentales,
      )..where((t) => t.lineaId.equals(lineaId))).go();

      if (acordes.isNotEmpty) {
        await batch((b) {
          b.insertAll(acordesInstrumentales, [
            for (final a in acordes)
              AcordesInstrumentalesCompanion.insert(
                id: a.id,
                lineaId: lineaId,
                orden: a.orden,
                acordeEbnf: a.acorde.formatear(),
              ),
          ]);
        });
      }

      await (update(canciones)..where((t) => t.id.equals(cancionId))).write(
        CancionesCompanion(updatedAt: Value(updatedAt)),
      );
    });
  }

  /// Consulta cuántos Servicios distintos referencian esta canción (CIPUC-SEC-03).
  Future<List<String>> obtenerNombresServiciosAfectados(
    String cancionId,
  ) async {
    final rows = await customSelect(
      '''
      SELECT DISTINCT s.nombre AS nombre
      FROM servicio s
      INNER JOIN servicio_item si ON si.servicio_id = s.id
      WHERE si.cancion_id = ?
      ORDER BY s.nombre ASC
      ''',
      variables: [Variable.withString(cancionId)],
      readsFrom: {servicios, servicioItems},
    ).get();

    return [for (final r in rows) r.read<String>('nombre')];
  }

  /// Elimina la Canción Base; PRAGMA foreign_keys = ON propaga en cascada a
  /// líneas, palabras, ranuras, acordes instrumentales y servicio_item.
  Future<void> deleteCascade(String cancionId) {
    return transaction(() async {
      await (delete(canciones)..where((t) => t.id.equals(cancionId))).go();
    });
  }
}
