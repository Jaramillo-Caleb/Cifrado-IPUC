// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_dao.dart';

// ignore_for_file: type=lint
mixin _$SongDaoMixin on DatabaseAccessor<AppDatabase> {
  $CancionesTable get canciones => attachedDatabase.canciones;
  $LineasEtiquetadasTable get lineasEtiquetadas =>
      attachedDatabase.lineasEtiquetadas;
  $PalabrasTable get palabras => attachedDatabase.palabras;
  $RanurasAcordeTable get ranurasAcorde => attachedDatabase.ranurasAcorde;
  $AcordesInstrumentalesTable get acordesInstrumentales =>
      attachedDatabase.acordesInstrumentales;
  $ServiciosTable get servicios => attachedDatabase.servicios;
  $ServicioItemsTable get servicioItems => attachedDatabase.servicioItems;
  SongDaoManager get managers => SongDaoManager(this);
}

class SongDaoManager {
  final _$SongDaoMixin _db;
  SongDaoManager(this._db);
  $$CancionesTableTableManager get canciones =>
      $$CancionesTableTableManager(_db.attachedDatabase, _db.canciones);
  $$LineasEtiquetadasTableTableManager get lineasEtiquetadas =>
      $$LineasEtiquetadasTableTableManager(
        _db.attachedDatabase,
        _db.lineasEtiquetadas,
      );
  $$PalabrasTableTableManager get palabras =>
      $$PalabrasTableTableManager(_db.attachedDatabase, _db.palabras);
  $$RanurasAcordeTableTableManager get ranurasAcorde =>
      $$RanurasAcordeTableTableManager(_db.attachedDatabase, _db.ranurasAcorde);
  $$AcordesInstrumentalesTableTableManager get acordesInstrumentales =>
      $$AcordesInstrumentalesTableTableManager(
        _db.attachedDatabase,
        _db.acordesInstrumentales,
      );
  $$ServiciosTableTableManager get servicios =>
      $$ServiciosTableTableManager(_db.attachedDatabase, _db.servicios);
  $$ServicioItemsTableTableManager get servicioItems =>
      $$ServicioItemsTableTableManager(_db.attachedDatabase, _db.servicioItems);
}
