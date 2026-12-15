// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_dao.dart';

// ignore_for_file: type=lint
mixin _$ServiceDaoMixin on DatabaseAccessor<AppDatabase> {
  $ServiciosTable get servicios => attachedDatabase.servicios;
  $CancionesTable get canciones => attachedDatabase.canciones;
  $ServicioItemsTable get servicioItems => attachedDatabase.servicioItems;
  $LineasEtiquetadasTable get lineasEtiquetadas =>
      attachedDatabase.lineasEtiquetadas;
  $PalabrasTable get palabras => attachedDatabase.palabras;
  $RanurasAcordeTable get ranurasAcorde => attachedDatabase.ranurasAcorde;
  $AcordesInstrumentalesTable get acordesInstrumentales =>
      attachedDatabase.acordesInstrumentales;
  ServiceDaoManager get managers => ServiceDaoManager(this);
}

class ServiceDaoManager {
  final _$ServiceDaoMixin _db;
  ServiceDaoManager(this._db);
  $$ServiciosTableTableManager get servicios =>
      $$ServiciosTableTableManager(_db.attachedDatabase, _db.servicios);
  $$CancionesTableTableManager get canciones =>
      $$CancionesTableTableManager(_db.attachedDatabase, _db.canciones);
  $$ServicioItemsTableTableManager get servicioItems =>
      $$ServicioItemsTableTableManager(_db.attachedDatabase, _db.servicioItems);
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
}
