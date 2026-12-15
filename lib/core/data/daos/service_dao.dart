import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../database/app_database.dart';
import '../database/tables.dart';
import 'song_dao.dart';

part 'service_dao.g.dart';

@DriftAccessor(
  tables: [
    Servicios,
    ServicioItems,
    Canciones,
    LineasEtiquetadas,
    Palabras,
    RanurasAcorde,
    AcordesInstrumentales,
  ],
)
class ServiceDao extends DatabaseAccessor<AppDatabase> with _$ServiceDaoMixin {
  ServiceDao(super.db);

  /// Observa todos los Servicios ordenados por actualización reciente.
  Stream<List<Servicio>> watchAllServices() {
    final trigger = customSelect(
      'SELECT id FROM servicio',
      readsFrom: {servicios, servicioItems},
    ).watch();

    return trigger.asyncMap((_) => getAllServices());
  }

  Future<List<Servicio>> getAllServices() async {
    final srvRows = await (select(
      servicios,
    )..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();
    if (srvRows.isEmpty) return const [];

    final itemRows = await (select(
      servicioItems,
    )..orderBy([(t) => OrderingTerm.asc(t.orden)])).get();

    final itemsBySrv = <String, List<ServicioItem>>{};
    for (final r in itemRows) {
      itemsBySrv
          .putIfAbsent(r.servicioId, () => [])
          .add(
            ServicioItem(
              id: r.id,
              servicioId: r.servicioId,
              cancionId: r.cancionId,
              orden: r.orden,
            ),
          );
    }

    return [
      for (final s in srvRows)
        Servicio(
          id: s.id,
          nombre: s.nombre,
          createdAt: s.createdAt,
          updatedAt: s.updatedAt,
          items: itemsBySrv[s.id] ?? const [],
        ),
    ];
  }

  /// Observa un Servicio con sus Canciones Base hidratadas en orden (CIPUC-SEC-02).
  /// Si se edita una Canción Base referenciada, este stream emite automáticamente.
  Stream<Servicio?> watchServicioConCanciones(String servicioId) {
    final trigger = customSelect(
      'SELECT id FROM servicio WHERE id = ?',
      variables: [Variable.withString(servicioId)],
      readsFrom: {
        servicios,
        servicioItems,
        canciones,
        lineasEtiquetadas,
        palabras,
        ranurasAcorde,
        acordesInstrumentales,
      },
    ).watch();

    return trigger.asyncMap((_) => getServicioConCanciones(servicioId));
  }

  Future<Servicio?> getServicioConCanciones(String servicioId) async {
    final srvRow = await (select(
      servicios,
    )..where((t) => t.id.equals(servicioId))).getSingleOrNull();
    if (srvRow == null) return null;

    final itemRows =
        await (select(servicioItems)
              ..where((t) => t.servicioId.equals(servicioId))
              ..orderBy([(t) => OrderingTerm.asc(t.orden)]))
            .get();

    final songDao = SongDao(attachedDatabase);
    final uniqueIds = {for (final r in itemRows) r.cancionId};
    final songCache = <String, Cancion>{};

    for (final cId in uniqueIds) {
      final song = await songDao.getSongById(cId);
      if (song != null) songCache[cId] = song;
    }

    final items = [
      for (final r in itemRows)
        ServicioItem(
          id: r.id,
          servicioId: r.servicioId,
          cancionId: r.cancionId,
          orden: r.orden,
          cancion: songCache[r.cancionId],
        ),
    ];

    return Servicio(
      id: srvRow.id,
      nombre: srvRow.nombre,
      createdAt: srvRow.createdAt,
      updatedAt: srvRow.updatedAt,
      items: items,
    );
  }

  /// Crea o actualiza un Servicio y su lista ordenada de ítems (RNF-02).
  Future<void> guardarServicio(Servicio servicio) {
    return transaction(() async {
      await into(servicios).insertOnConflictUpdate(
        ServiciosCompanion.insert(
          id: servicio.id,
          nombre: servicio.nombre,
          createdAt: servicio.createdAt,
          updatedAt: servicio.updatedAt,
        ),
      );

      await (delete(
        servicioItems,
      )..where((t) => t.servicioId.equals(servicio.id))).go();

      if (servicio.items.isNotEmpty) {
        await batch((b) {
          b.insertAll(servicioItems, [
            for (final item in servicio.items)
              ServicioItemsCompanion.insert(
                id: item.id,
                servicioId: servicio.id,
                cancionId: item.cancionId,
                orden: item.orden,
              ),
          ]);
        });
      }
    });
  }

  /// Elimina un Servicio sin afectar ninguna Canción Base de Biblioteca (RF-09).
  Future<void> deleteServicio(String servicioId) {
    return transaction(() async {
      await (delete(servicios)..where((t) => t.id.equals(servicioId))).go();
    });
  }
}
