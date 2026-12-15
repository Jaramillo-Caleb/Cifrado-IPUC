import 'package:drift/drift.dart';

@DataClassName('CancionRow')
@TableIndex(name: 'idx_cancion_titulo', columns: {#titulo})
class Canciones extends Table {
  @override
  String get tableName => 'cancion';

  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get titulo => text()();
  TextColumn get tonalidadRef => text().nullable()();
  TextColumn get escalaPreferida =>
      text().withDefault(const Constant('AUTO'))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LineaEtiquetadaRow')
@TableIndex(name: 'idx_linea_cancion', columns: {#cancionId, #orden})
class LineasEtiquetadas extends Table {
  @override
  String get tableName => 'linea_etiquetada';

  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get cancionId =>
      text().references(Canciones, #id, onDelete: KeyAction.cascade)();
  IntColumn get orden => integer()();
  TextColumn get etiquetaSeccion => text()();
  TextColumn get tipo => text()(); // 'TEXTO' | 'INSTRUMENTAL'

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {cancionId, orden},
  ];
}

@DataClassName('PalabraRow')
@TableIndex(name: 'idx_palabra_linea', columns: {#lineaId, #orden})
@TableIndex(name: 'idx_palabra_texto', columns: {#texto})
class Palabras extends Table {
  @override
  String get tableName => 'palabra';

  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get lineaId =>
      text().references(LineasEtiquetadas, #id, onDelete: KeyAction.cascade)();
  IntColumn get orden => integer()();
  TextColumn get texto => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {lineaId, orden},
  ];
}

@DataClassName('RanuraAcordeRow')
@TableIndex(name: 'idx_ranura_palabra', columns: {#palabraId})
class RanurasAcorde extends Table {
  @override
  String get tableName => 'ranura_acorde';

  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get palabraId =>
      text().references(Palabras, #id, onDelete: KeyAction.cascade)();
  IntColumn get posicion => integer()(); // 1 | 2
  TextColumn get acordeEbnf => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {palabraId, posicion},
  ];
}

@DataClassName('AcordeInstrumentalRow')
@TableIndex(name: 'idx_instr_linea', columns: {#lineaId, #orden})
class AcordesInstrumentales extends Table {
  @override
  String get tableName => 'acorde_instrumental';

  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get lineaId =>
      text().references(LineasEtiquetadas, #id, onDelete: KeyAction.cascade)();
  IntColumn get orden => integer()();
  TextColumn get acordeEbnf => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {lineaId, orden},
  ];
}

@DataClassName('ServicioRow')
class Servicios extends Table {
  @override
  String get tableName => 'servicio';

  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get nombre => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ServicioItemRow')
@TableIndex(name: 'idx_srvitem_servicio', columns: {#servicioId, #orden})
@TableIndex(name: 'idx_srvitem_cancion', columns: {#cancionId})
class ServicioItems extends Table {
  @override
  String get tableName => 'servicio_item';

  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get servicioId =>
      text().references(Servicios, #id, onDelete: KeyAction.cascade)();
  TextColumn get cancionId =>
      text().references(Canciones, #id, onDelete: KeyAction.cascade)();
  IntColumn get orden => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {servicioId, orden},
  ];
}
