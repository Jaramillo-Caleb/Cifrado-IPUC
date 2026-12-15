import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../daos/service_dao.dart';
import '../daos/song_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Canciones,
    LineasEtiquetadas,
    Palabras,
    RanurasAcorde,
    AcordesInstrumentales,
    Servicios,
    ServicioItems,
  ],
  daos: [SongDao, ServiceDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      // Obligatorio en SQLite para activar ON DELETE CASCADE (ADR-03 / RF-04)
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'cifrado_ipuc');
  }
}
