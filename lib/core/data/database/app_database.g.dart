// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CancionesTable extends Canciones
    with TableInfo<$CancionesTable, CancionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CancionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tonalidadRefMeta = const VerificationMeta(
    'tonalidadRef',
  );
  @override
  late final GeneratedColumn<String> tonalidadRef = GeneratedColumn<String>(
    'tonalidad_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _escalaPreferidaMeta = const VerificationMeta(
    'escalaPreferida',
  );
  @override
  late final GeneratedColumn<String> escalaPreferida = GeneratedColumn<String>(
    'escala_preferida',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('AUTO'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    titulo,
    tonalidadRef,
    escalaPreferida,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cancion';
  @override
  VerificationContext validateIntegrity(
    Insertable<CancionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('tonalidad_ref')) {
      context.handle(
        _tonalidadRefMeta,
        tonalidadRef.isAcceptableOrUnknown(
          data['tonalidad_ref']!,
          _tonalidadRefMeta,
        ),
      );
    }
    if (data.containsKey('escala_preferida')) {
      context.handle(
        _escalaPreferidaMeta,
        escalaPreferida.isAcceptableOrUnknown(
          data['escala_preferida']!,
          _escalaPreferidaMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CancionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CancionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      tonalidadRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tonalidad_ref'],
      ),
      escalaPreferida: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}escala_preferida'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CancionesTable createAlias(String alias) {
    return $CancionesTable(attachedDatabase, alias);
  }
}

class CancionRow extends DataClass implements Insertable<CancionRow> {
  final String id;
  final String titulo;
  final String? tonalidadRef;
  final String escalaPreferida;
  final int createdAt;
  final int updatedAt;
  const CancionRow({
    required this.id,
    required this.titulo,
    this.tonalidadRef,
    required this.escalaPreferida,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['titulo'] = Variable<String>(titulo);
    if (!nullToAbsent || tonalidadRef != null) {
      map['tonalidad_ref'] = Variable<String>(tonalidadRef);
    }
    map['escala_preferida'] = Variable<String>(escalaPreferida);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  CancionesCompanion toCompanion(bool nullToAbsent) {
    return CancionesCompanion(
      id: Value(id),
      titulo: Value(titulo),
      tonalidadRef: tonalidadRef == null && nullToAbsent
          ? const Value.absent()
          : Value(tonalidadRef),
      escalaPreferida: Value(escalaPreferida),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CancionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CancionRow(
      id: serializer.fromJson<String>(json['id']),
      titulo: serializer.fromJson<String>(json['titulo']),
      tonalidadRef: serializer.fromJson<String?>(json['tonalidadRef']),
      escalaPreferida: serializer.fromJson<String>(json['escalaPreferida']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'titulo': serializer.toJson<String>(titulo),
      'tonalidadRef': serializer.toJson<String?>(tonalidadRef),
      'escalaPreferida': serializer.toJson<String>(escalaPreferida),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  CancionRow copyWith({
    String? id,
    String? titulo,
    Value<String?> tonalidadRef = const Value.absent(),
    String? escalaPreferida,
    int? createdAt,
    int? updatedAt,
  }) => CancionRow(
    id: id ?? this.id,
    titulo: titulo ?? this.titulo,
    tonalidadRef: tonalidadRef.present ? tonalidadRef.value : this.tonalidadRef,
    escalaPreferida: escalaPreferida ?? this.escalaPreferida,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CancionRow copyWithCompanion(CancionesCompanion data) {
    return CancionRow(
      id: data.id.present ? data.id.value : this.id,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      tonalidadRef: data.tonalidadRef.present
          ? data.tonalidadRef.value
          : this.tonalidadRef,
      escalaPreferida: data.escalaPreferida.present
          ? data.escalaPreferida.value
          : this.escalaPreferida,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CancionRow(')
          ..write('id: $id, ')
          ..write('titulo: $titulo, ')
          ..write('tonalidadRef: $tonalidadRef, ')
          ..write('escalaPreferida: $escalaPreferida, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    titulo,
    tonalidadRef,
    escalaPreferida,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancionRow &&
          other.id == this.id &&
          other.titulo == this.titulo &&
          other.tonalidadRef == this.tonalidadRef &&
          other.escalaPreferida == this.escalaPreferida &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CancionesCompanion extends UpdateCompanion<CancionRow> {
  final Value<String> id;
  final Value<String> titulo;
  final Value<String?> tonalidadRef;
  final Value<String> escalaPreferida;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const CancionesCompanion({
    this.id = const Value.absent(),
    this.titulo = const Value.absent(),
    this.tonalidadRef = const Value.absent(),
    this.escalaPreferida = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CancionesCompanion.insert({
    required String id,
    required String titulo,
    this.tonalidadRef = const Value.absent(),
    this.escalaPreferida = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       titulo = Value(titulo),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CancionRow> custom({
    Expression<String>? id,
    Expression<String>? titulo,
    Expression<String>? tonalidadRef,
    Expression<String>? escalaPreferida,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titulo != null) 'titulo': titulo,
      if (tonalidadRef != null) 'tonalidad_ref': tonalidadRef,
      if (escalaPreferida != null) 'escala_preferida': escalaPreferida,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CancionesCompanion copyWith({
    Value<String>? id,
    Value<String>? titulo,
    Value<String?>? tonalidadRef,
    Value<String>? escalaPreferida,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return CancionesCompanion(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      tonalidadRef: tonalidadRef ?? this.tonalidadRef,
      escalaPreferida: escalaPreferida ?? this.escalaPreferida,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (tonalidadRef.present) {
      map['tonalidad_ref'] = Variable<String>(tonalidadRef.value);
    }
    if (escalaPreferida.present) {
      map['escala_preferida'] = Variable<String>(escalaPreferida.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CancionesCompanion(')
          ..write('id: $id, ')
          ..write('titulo: $titulo, ')
          ..write('tonalidadRef: $tonalidadRef, ')
          ..write('escalaPreferida: $escalaPreferida, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LineasEtiquetadasTable extends LineasEtiquetadas
    with TableInfo<$LineasEtiquetadasTable, LineaEtiquetadaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LineasEtiquetadasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cancionIdMeta = const VerificationMeta(
    'cancionId',
  );
  @override
  late final GeneratedColumn<String> cancionId = GeneratedColumn<String>(
    'cancion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cancion (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etiquetaSeccionMeta = const VerificationMeta(
    'etiquetaSeccion',
  );
  @override
  late final GeneratedColumn<String> etiquetaSeccion = GeneratedColumn<String>(
    'etiqueta_seccion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cancionId,
    orden,
    etiquetaSeccion,
    tipo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'linea_etiquetada';
  @override
  VerificationContext validateIntegrity(
    Insertable<LineaEtiquetadaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cancion_id')) {
      context.handle(
        _cancionIdMeta,
        cancionId.isAcceptableOrUnknown(data['cancion_id']!, _cancionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cancionIdMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    if (data.containsKey('etiqueta_seccion')) {
      context.handle(
        _etiquetaSeccionMeta,
        etiquetaSeccion.isAcceptableOrUnknown(
          data['etiqueta_seccion']!,
          _etiquetaSeccionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_etiquetaSeccionMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {cancionId, orden},
  ];
  @override
  LineaEtiquetadaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LineaEtiquetadaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cancionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cancion_id'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      etiquetaSeccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etiqueta_seccion'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
    );
  }

  @override
  $LineasEtiquetadasTable createAlias(String alias) {
    return $LineasEtiquetadasTable(attachedDatabase, alias);
  }
}

class LineaEtiquetadaRow extends DataClass
    implements Insertable<LineaEtiquetadaRow> {
  final String id;
  final String cancionId;
  final int orden;
  final String etiquetaSeccion;
  final String tipo;
  const LineaEtiquetadaRow({
    required this.id,
    required this.cancionId,
    required this.orden,
    required this.etiquetaSeccion,
    required this.tipo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cancion_id'] = Variable<String>(cancionId);
    map['orden'] = Variable<int>(orden);
    map['etiqueta_seccion'] = Variable<String>(etiquetaSeccion);
    map['tipo'] = Variable<String>(tipo);
    return map;
  }

  LineasEtiquetadasCompanion toCompanion(bool nullToAbsent) {
    return LineasEtiquetadasCompanion(
      id: Value(id),
      cancionId: Value(cancionId),
      orden: Value(orden),
      etiquetaSeccion: Value(etiquetaSeccion),
      tipo: Value(tipo),
    );
  }

  factory LineaEtiquetadaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LineaEtiquetadaRow(
      id: serializer.fromJson<String>(json['id']),
      cancionId: serializer.fromJson<String>(json['cancionId']),
      orden: serializer.fromJson<int>(json['orden']),
      etiquetaSeccion: serializer.fromJson<String>(json['etiquetaSeccion']),
      tipo: serializer.fromJson<String>(json['tipo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cancionId': serializer.toJson<String>(cancionId),
      'orden': serializer.toJson<int>(orden),
      'etiquetaSeccion': serializer.toJson<String>(etiquetaSeccion),
      'tipo': serializer.toJson<String>(tipo),
    };
  }

  LineaEtiquetadaRow copyWith({
    String? id,
    String? cancionId,
    int? orden,
    String? etiquetaSeccion,
    String? tipo,
  }) => LineaEtiquetadaRow(
    id: id ?? this.id,
    cancionId: cancionId ?? this.cancionId,
    orden: orden ?? this.orden,
    etiquetaSeccion: etiquetaSeccion ?? this.etiquetaSeccion,
    tipo: tipo ?? this.tipo,
  );
  LineaEtiquetadaRow copyWithCompanion(LineasEtiquetadasCompanion data) {
    return LineaEtiquetadaRow(
      id: data.id.present ? data.id.value : this.id,
      cancionId: data.cancionId.present ? data.cancionId.value : this.cancionId,
      orden: data.orden.present ? data.orden.value : this.orden,
      etiquetaSeccion: data.etiquetaSeccion.present
          ? data.etiquetaSeccion.value
          : this.etiquetaSeccion,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LineaEtiquetadaRow(')
          ..write('id: $id, ')
          ..write('cancionId: $cancionId, ')
          ..write('orden: $orden, ')
          ..write('etiquetaSeccion: $etiquetaSeccion, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cancionId, orden, etiquetaSeccion, tipo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LineaEtiquetadaRow &&
          other.id == this.id &&
          other.cancionId == this.cancionId &&
          other.orden == this.orden &&
          other.etiquetaSeccion == this.etiquetaSeccion &&
          other.tipo == this.tipo);
}

class LineasEtiquetadasCompanion extends UpdateCompanion<LineaEtiquetadaRow> {
  final Value<String> id;
  final Value<String> cancionId;
  final Value<int> orden;
  final Value<String> etiquetaSeccion;
  final Value<String> tipo;
  final Value<int> rowid;
  const LineasEtiquetadasCompanion({
    this.id = const Value.absent(),
    this.cancionId = const Value.absent(),
    this.orden = const Value.absent(),
    this.etiquetaSeccion = const Value.absent(),
    this.tipo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LineasEtiquetadasCompanion.insert({
    required String id,
    required String cancionId,
    required int orden,
    required String etiquetaSeccion,
    required String tipo,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cancionId = Value(cancionId),
       orden = Value(orden),
       etiquetaSeccion = Value(etiquetaSeccion),
       tipo = Value(tipo);
  static Insertable<LineaEtiquetadaRow> custom({
    Expression<String>? id,
    Expression<String>? cancionId,
    Expression<int>? orden,
    Expression<String>? etiquetaSeccion,
    Expression<String>? tipo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cancionId != null) 'cancion_id': cancionId,
      if (orden != null) 'orden': orden,
      if (etiquetaSeccion != null) 'etiqueta_seccion': etiquetaSeccion,
      if (tipo != null) 'tipo': tipo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LineasEtiquetadasCompanion copyWith({
    Value<String>? id,
    Value<String>? cancionId,
    Value<int>? orden,
    Value<String>? etiquetaSeccion,
    Value<String>? tipo,
    Value<int>? rowid,
  }) {
    return LineasEtiquetadasCompanion(
      id: id ?? this.id,
      cancionId: cancionId ?? this.cancionId,
      orden: orden ?? this.orden,
      etiquetaSeccion: etiquetaSeccion ?? this.etiquetaSeccion,
      tipo: tipo ?? this.tipo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cancionId.present) {
      map['cancion_id'] = Variable<String>(cancionId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (etiquetaSeccion.present) {
      map['etiqueta_seccion'] = Variable<String>(etiquetaSeccion.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LineasEtiquetadasCompanion(')
          ..write('id: $id, ')
          ..write('cancionId: $cancionId, ')
          ..write('orden: $orden, ')
          ..write('etiquetaSeccion: $etiquetaSeccion, ')
          ..write('tipo: $tipo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PalabrasTable extends Palabras
    with TableInfo<$PalabrasTable, PalabraRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PalabrasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineaIdMeta = const VerificationMeta(
    'lineaId',
  );
  @override
  late final GeneratedColumn<String> lineaId = GeneratedColumn<String>(
    'linea_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES linea_etiquetada (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textoMeta = const VerificationMeta('texto');
  @override
  late final GeneratedColumn<String> texto = GeneratedColumn<String>(
    'texto',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, lineaId, orden, texto];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'palabra';
  @override
  VerificationContext validateIntegrity(
    Insertable<PalabraRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('linea_id')) {
      context.handle(
        _lineaIdMeta,
        lineaId.isAcceptableOrUnknown(data['linea_id']!, _lineaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lineaIdMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    if (data.containsKey('texto')) {
      context.handle(
        _textoMeta,
        texto.isAcceptableOrUnknown(data['texto']!, _textoMeta),
      );
    } else if (isInserting) {
      context.missing(_textoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {lineaId, orden},
  ];
  @override
  PalabraRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PalabraRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      lineaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linea_id'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      texto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}texto'],
      )!,
    );
  }

  @override
  $PalabrasTable createAlias(String alias) {
    return $PalabrasTable(attachedDatabase, alias);
  }
}

class PalabraRow extends DataClass implements Insertable<PalabraRow> {
  final String id;
  final String lineaId;
  final int orden;
  final String texto;
  const PalabraRow({
    required this.id,
    required this.lineaId,
    required this.orden,
    required this.texto,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['linea_id'] = Variable<String>(lineaId);
    map['orden'] = Variable<int>(orden);
    map['texto'] = Variable<String>(texto);
    return map;
  }

  PalabrasCompanion toCompanion(bool nullToAbsent) {
    return PalabrasCompanion(
      id: Value(id),
      lineaId: Value(lineaId),
      orden: Value(orden),
      texto: Value(texto),
    );
  }

  factory PalabraRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PalabraRow(
      id: serializer.fromJson<String>(json['id']),
      lineaId: serializer.fromJson<String>(json['lineaId']),
      orden: serializer.fromJson<int>(json['orden']),
      texto: serializer.fromJson<String>(json['texto']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'lineaId': serializer.toJson<String>(lineaId),
      'orden': serializer.toJson<int>(orden),
      'texto': serializer.toJson<String>(texto),
    };
  }

  PalabraRow copyWith({
    String? id,
    String? lineaId,
    int? orden,
    String? texto,
  }) => PalabraRow(
    id: id ?? this.id,
    lineaId: lineaId ?? this.lineaId,
    orden: orden ?? this.orden,
    texto: texto ?? this.texto,
  );
  PalabraRow copyWithCompanion(PalabrasCompanion data) {
    return PalabraRow(
      id: data.id.present ? data.id.value : this.id,
      lineaId: data.lineaId.present ? data.lineaId.value : this.lineaId,
      orden: data.orden.present ? data.orden.value : this.orden,
      texto: data.texto.present ? data.texto.value : this.texto,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PalabraRow(')
          ..write('id: $id, ')
          ..write('lineaId: $lineaId, ')
          ..write('orden: $orden, ')
          ..write('texto: $texto')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lineaId, orden, texto);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PalabraRow &&
          other.id == this.id &&
          other.lineaId == this.lineaId &&
          other.orden == this.orden &&
          other.texto == this.texto);
}

class PalabrasCompanion extends UpdateCompanion<PalabraRow> {
  final Value<String> id;
  final Value<String> lineaId;
  final Value<int> orden;
  final Value<String> texto;
  final Value<int> rowid;
  const PalabrasCompanion({
    this.id = const Value.absent(),
    this.lineaId = const Value.absent(),
    this.orden = const Value.absent(),
    this.texto = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PalabrasCompanion.insert({
    required String id,
    required String lineaId,
    required int orden,
    required String texto,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lineaId = Value(lineaId),
       orden = Value(orden),
       texto = Value(texto);
  static Insertable<PalabraRow> custom({
    Expression<String>? id,
    Expression<String>? lineaId,
    Expression<int>? orden,
    Expression<String>? texto,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lineaId != null) 'linea_id': lineaId,
      if (orden != null) 'orden': orden,
      if (texto != null) 'texto': texto,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PalabrasCompanion copyWith({
    Value<String>? id,
    Value<String>? lineaId,
    Value<int>? orden,
    Value<String>? texto,
    Value<int>? rowid,
  }) {
    return PalabrasCompanion(
      id: id ?? this.id,
      lineaId: lineaId ?? this.lineaId,
      orden: orden ?? this.orden,
      texto: texto ?? this.texto,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lineaId.present) {
      map['linea_id'] = Variable<String>(lineaId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (texto.present) {
      map['texto'] = Variable<String>(texto.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PalabrasCompanion(')
          ..write('id: $id, ')
          ..write('lineaId: $lineaId, ')
          ..write('orden: $orden, ')
          ..write('texto: $texto, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RanurasAcordeTable extends RanurasAcorde
    with TableInfo<$RanurasAcordeTable, RanuraAcordeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RanurasAcordeTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _palabraIdMeta = const VerificationMeta(
    'palabraId',
  );
  @override
  late final GeneratedColumn<String> palabraId = GeneratedColumn<String>(
    'palabra_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES palabra (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _posicionMeta = const VerificationMeta(
    'posicion',
  );
  @override
  late final GeneratedColumn<int> posicion = GeneratedColumn<int>(
    'posicion',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acordeEbnfMeta = const VerificationMeta(
    'acordeEbnf',
  );
  @override
  late final GeneratedColumn<String> acordeEbnf = GeneratedColumn<String>(
    'acorde_ebnf',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, palabraId, posicion, acordeEbnf];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ranura_acorde';
  @override
  VerificationContext validateIntegrity(
    Insertable<RanuraAcordeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('palabra_id')) {
      context.handle(
        _palabraIdMeta,
        palabraId.isAcceptableOrUnknown(data['palabra_id']!, _palabraIdMeta),
      );
    } else if (isInserting) {
      context.missing(_palabraIdMeta);
    }
    if (data.containsKey('posicion')) {
      context.handle(
        _posicionMeta,
        posicion.isAcceptableOrUnknown(data['posicion']!, _posicionMeta),
      );
    } else if (isInserting) {
      context.missing(_posicionMeta);
    }
    if (data.containsKey('acorde_ebnf')) {
      context.handle(
        _acordeEbnfMeta,
        acordeEbnf.isAcceptableOrUnknown(data['acorde_ebnf']!, _acordeEbnfMeta),
      );
    } else if (isInserting) {
      context.missing(_acordeEbnfMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {palabraId, posicion},
  ];
  @override
  RanuraAcordeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RanuraAcordeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      palabraId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}palabra_id'],
      )!,
      posicion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posicion'],
      )!,
      acordeEbnf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}acorde_ebnf'],
      )!,
    );
  }

  @override
  $RanurasAcordeTable createAlias(String alias) {
    return $RanurasAcordeTable(attachedDatabase, alias);
  }
}

class RanuraAcordeRow extends DataClass implements Insertable<RanuraAcordeRow> {
  final String id;
  final String palabraId;
  final int posicion;
  final String acordeEbnf;
  const RanuraAcordeRow({
    required this.id,
    required this.palabraId,
    required this.posicion,
    required this.acordeEbnf,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['palabra_id'] = Variable<String>(palabraId);
    map['posicion'] = Variable<int>(posicion);
    map['acorde_ebnf'] = Variable<String>(acordeEbnf);
    return map;
  }

  RanurasAcordeCompanion toCompanion(bool nullToAbsent) {
    return RanurasAcordeCompanion(
      id: Value(id),
      palabraId: Value(palabraId),
      posicion: Value(posicion),
      acordeEbnf: Value(acordeEbnf),
    );
  }

  factory RanuraAcordeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RanuraAcordeRow(
      id: serializer.fromJson<String>(json['id']),
      palabraId: serializer.fromJson<String>(json['palabraId']),
      posicion: serializer.fromJson<int>(json['posicion']),
      acordeEbnf: serializer.fromJson<String>(json['acordeEbnf']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'palabraId': serializer.toJson<String>(palabraId),
      'posicion': serializer.toJson<int>(posicion),
      'acordeEbnf': serializer.toJson<String>(acordeEbnf),
    };
  }

  RanuraAcordeRow copyWith({
    String? id,
    String? palabraId,
    int? posicion,
    String? acordeEbnf,
  }) => RanuraAcordeRow(
    id: id ?? this.id,
    palabraId: palabraId ?? this.palabraId,
    posicion: posicion ?? this.posicion,
    acordeEbnf: acordeEbnf ?? this.acordeEbnf,
  );
  RanuraAcordeRow copyWithCompanion(RanurasAcordeCompanion data) {
    return RanuraAcordeRow(
      id: data.id.present ? data.id.value : this.id,
      palabraId: data.palabraId.present ? data.palabraId.value : this.palabraId,
      posicion: data.posicion.present ? data.posicion.value : this.posicion,
      acordeEbnf: data.acordeEbnf.present
          ? data.acordeEbnf.value
          : this.acordeEbnf,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RanuraAcordeRow(')
          ..write('id: $id, ')
          ..write('palabraId: $palabraId, ')
          ..write('posicion: $posicion, ')
          ..write('acordeEbnf: $acordeEbnf')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, palabraId, posicion, acordeEbnf);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RanuraAcordeRow &&
          other.id == this.id &&
          other.palabraId == this.palabraId &&
          other.posicion == this.posicion &&
          other.acordeEbnf == this.acordeEbnf);
}

class RanurasAcordeCompanion extends UpdateCompanion<RanuraAcordeRow> {
  final Value<String> id;
  final Value<String> palabraId;
  final Value<int> posicion;
  final Value<String> acordeEbnf;
  final Value<int> rowid;
  const RanurasAcordeCompanion({
    this.id = const Value.absent(),
    this.palabraId = const Value.absent(),
    this.posicion = const Value.absent(),
    this.acordeEbnf = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RanurasAcordeCompanion.insert({
    required String id,
    required String palabraId,
    required int posicion,
    required String acordeEbnf,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       palabraId = Value(palabraId),
       posicion = Value(posicion),
       acordeEbnf = Value(acordeEbnf);
  static Insertable<RanuraAcordeRow> custom({
    Expression<String>? id,
    Expression<String>? palabraId,
    Expression<int>? posicion,
    Expression<String>? acordeEbnf,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (palabraId != null) 'palabra_id': palabraId,
      if (posicion != null) 'posicion': posicion,
      if (acordeEbnf != null) 'acorde_ebnf': acordeEbnf,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RanurasAcordeCompanion copyWith({
    Value<String>? id,
    Value<String>? palabraId,
    Value<int>? posicion,
    Value<String>? acordeEbnf,
    Value<int>? rowid,
  }) {
    return RanurasAcordeCompanion(
      id: id ?? this.id,
      palabraId: palabraId ?? this.palabraId,
      posicion: posicion ?? this.posicion,
      acordeEbnf: acordeEbnf ?? this.acordeEbnf,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (palabraId.present) {
      map['palabra_id'] = Variable<String>(palabraId.value);
    }
    if (posicion.present) {
      map['posicion'] = Variable<int>(posicion.value);
    }
    if (acordeEbnf.present) {
      map['acorde_ebnf'] = Variable<String>(acordeEbnf.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RanurasAcordeCompanion(')
          ..write('id: $id, ')
          ..write('palabraId: $palabraId, ')
          ..write('posicion: $posicion, ')
          ..write('acordeEbnf: $acordeEbnf, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcordesInstrumentalesTable extends AcordesInstrumentales
    with TableInfo<$AcordesInstrumentalesTable, AcordeInstrumentalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcordesInstrumentalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineaIdMeta = const VerificationMeta(
    'lineaId',
  );
  @override
  late final GeneratedColumn<String> lineaId = GeneratedColumn<String>(
    'linea_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES linea_etiquetada (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acordeEbnfMeta = const VerificationMeta(
    'acordeEbnf',
  );
  @override
  late final GeneratedColumn<String> acordeEbnf = GeneratedColumn<String>(
    'acorde_ebnf',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, lineaId, orden, acordeEbnf];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acorde_instrumental';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcordeInstrumentalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('linea_id')) {
      context.handle(
        _lineaIdMeta,
        lineaId.isAcceptableOrUnknown(data['linea_id']!, _lineaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lineaIdMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    if (data.containsKey('acorde_ebnf')) {
      context.handle(
        _acordeEbnfMeta,
        acordeEbnf.isAcceptableOrUnknown(data['acorde_ebnf']!, _acordeEbnfMeta),
      );
    } else if (isInserting) {
      context.missing(_acordeEbnfMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {lineaId, orden},
  ];
  @override
  AcordeInstrumentalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcordeInstrumentalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      lineaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linea_id'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      acordeEbnf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}acorde_ebnf'],
      )!,
    );
  }

  @override
  $AcordesInstrumentalesTable createAlias(String alias) {
    return $AcordesInstrumentalesTable(attachedDatabase, alias);
  }
}

class AcordeInstrumentalRow extends DataClass
    implements Insertable<AcordeInstrumentalRow> {
  final String id;
  final String lineaId;
  final int orden;
  final String acordeEbnf;
  const AcordeInstrumentalRow({
    required this.id,
    required this.lineaId,
    required this.orden,
    required this.acordeEbnf,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['linea_id'] = Variable<String>(lineaId);
    map['orden'] = Variable<int>(orden);
    map['acorde_ebnf'] = Variable<String>(acordeEbnf);
    return map;
  }

  AcordesInstrumentalesCompanion toCompanion(bool nullToAbsent) {
    return AcordesInstrumentalesCompanion(
      id: Value(id),
      lineaId: Value(lineaId),
      orden: Value(orden),
      acordeEbnf: Value(acordeEbnf),
    );
  }

  factory AcordeInstrumentalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcordeInstrumentalRow(
      id: serializer.fromJson<String>(json['id']),
      lineaId: serializer.fromJson<String>(json['lineaId']),
      orden: serializer.fromJson<int>(json['orden']),
      acordeEbnf: serializer.fromJson<String>(json['acordeEbnf']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'lineaId': serializer.toJson<String>(lineaId),
      'orden': serializer.toJson<int>(orden),
      'acordeEbnf': serializer.toJson<String>(acordeEbnf),
    };
  }

  AcordeInstrumentalRow copyWith({
    String? id,
    String? lineaId,
    int? orden,
    String? acordeEbnf,
  }) => AcordeInstrumentalRow(
    id: id ?? this.id,
    lineaId: lineaId ?? this.lineaId,
    orden: orden ?? this.orden,
    acordeEbnf: acordeEbnf ?? this.acordeEbnf,
  );
  AcordeInstrumentalRow copyWithCompanion(AcordesInstrumentalesCompanion data) {
    return AcordeInstrumentalRow(
      id: data.id.present ? data.id.value : this.id,
      lineaId: data.lineaId.present ? data.lineaId.value : this.lineaId,
      orden: data.orden.present ? data.orden.value : this.orden,
      acordeEbnf: data.acordeEbnf.present
          ? data.acordeEbnf.value
          : this.acordeEbnf,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcordeInstrumentalRow(')
          ..write('id: $id, ')
          ..write('lineaId: $lineaId, ')
          ..write('orden: $orden, ')
          ..write('acordeEbnf: $acordeEbnf')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lineaId, orden, acordeEbnf);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcordeInstrumentalRow &&
          other.id == this.id &&
          other.lineaId == this.lineaId &&
          other.orden == this.orden &&
          other.acordeEbnf == this.acordeEbnf);
}

class AcordesInstrumentalesCompanion
    extends UpdateCompanion<AcordeInstrumentalRow> {
  final Value<String> id;
  final Value<String> lineaId;
  final Value<int> orden;
  final Value<String> acordeEbnf;
  final Value<int> rowid;
  const AcordesInstrumentalesCompanion({
    this.id = const Value.absent(),
    this.lineaId = const Value.absent(),
    this.orden = const Value.absent(),
    this.acordeEbnf = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcordesInstrumentalesCompanion.insert({
    required String id,
    required String lineaId,
    required int orden,
    required String acordeEbnf,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lineaId = Value(lineaId),
       orden = Value(orden),
       acordeEbnf = Value(acordeEbnf);
  static Insertable<AcordeInstrumentalRow> custom({
    Expression<String>? id,
    Expression<String>? lineaId,
    Expression<int>? orden,
    Expression<String>? acordeEbnf,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lineaId != null) 'linea_id': lineaId,
      if (orden != null) 'orden': orden,
      if (acordeEbnf != null) 'acorde_ebnf': acordeEbnf,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcordesInstrumentalesCompanion copyWith({
    Value<String>? id,
    Value<String>? lineaId,
    Value<int>? orden,
    Value<String>? acordeEbnf,
    Value<int>? rowid,
  }) {
    return AcordesInstrumentalesCompanion(
      id: id ?? this.id,
      lineaId: lineaId ?? this.lineaId,
      orden: orden ?? this.orden,
      acordeEbnf: acordeEbnf ?? this.acordeEbnf,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lineaId.present) {
      map['linea_id'] = Variable<String>(lineaId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (acordeEbnf.present) {
      map['acorde_ebnf'] = Variable<String>(acordeEbnf.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcordesInstrumentalesCompanion(')
          ..write('id: $id, ')
          ..write('lineaId: $lineaId, ')
          ..write('orden: $orden, ')
          ..write('acordeEbnf: $acordeEbnf, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServiciosTable extends Servicios
    with TableInfo<$ServiciosTable, ServicioRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiciosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nombre, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'servicio';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServicioRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServicioRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServicioRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ServiciosTable createAlias(String alias) {
    return $ServiciosTable(attachedDatabase, alias);
  }
}

class ServicioRow extends DataClass implements Insertable<ServicioRow> {
  final String id;
  final String nombre;
  final int createdAt;
  final int updatedAt;
  const ServicioRow({
    required this.id,
    required this.nombre,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nombre'] = Variable<String>(nombre);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ServiciosCompanion toCompanion(bool nullToAbsent) {
    return ServiciosCompanion(
      id: Value(id),
      nombre: Value(nombre),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ServicioRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServicioRow(
      id: serializer.fromJson<String>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nombre': serializer.toJson<String>(nombre),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ServicioRow copyWith({
    String? id,
    String? nombre,
    int? createdAt,
    int? updatedAt,
  }) => ServicioRow(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ServicioRow copyWithCompanion(ServiciosCompanion data) {
    return ServicioRow(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServicioRow(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServicioRow &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ServiciosCompanion extends UpdateCompanion<ServicioRow> {
  final Value<String> id;
  final Value<String> nombre;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ServiciosCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiciosCompanion.insert({
    required String id,
    required String nombre,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ServicioRow> custom({
    Expression<String>? id,
    Expression<String>? nombre,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiciosCompanion copyWith({
    Value<String>? id,
    Value<String>? nombre,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ServiciosCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiciosCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServicioItemsTable extends ServicioItems
    with TableInfo<$ServicioItemsTable, ServicioItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServicioItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servicioIdMeta = const VerificationMeta(
    'servicioId',
  );
  @override
  late final GeneratedColumn<String> servicioId = GeneratedColumn<String>(
    'servicio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES servicio (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _cancionIdMeta = const VerificationMeta(
    'cancionId',
  );
  @override
  late final GeneratedColumn<String> cancionId = GeneratedColumn<String>(
    'cancion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cancion (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, servicioId, cancionId, orden];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'servicio_item';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServicioItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('servicio_id')) {
      context.handle(
        _servicioIdMeta,
        servicioId.isAcceptableOrUnknown(data['servicio_id']!, _servicioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_servicioIdMeta);
    }
    if (data.containsKey('cancion_id')) {
      context.handle(
        _cancionIdMeta,
        cancionId.isAcceptableOrUnknown(data['cancion_id']!, _cancionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cancionIdMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {servicioId, orden},
  ];
  @override
  ServicioItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServicioItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      servicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}servicio_id'],
      )!,
      cancionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cancion_id'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
    );
  }

  @override
  $ServicioItemsTable createAlias(String alias) {
    return $ServicioItemsTable(attachedDatabase, alias);
  }
}

class ServicioItemRow extends DataClass implements Insertable<ServicioItemRow> {
  final String id;
  final String servicioId;
  final String cancionId;
  final int orden;
  const ServicioItemRow({
    required this.id,
    required this.servicioId,
    required this.cancionId,
    required this.orden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['servicio_id'] = Variable<String>(servicioId);
    map['cancion_id'] = Variable<String>(cancionId);
    map['orden'] = Variable<int>(orden);
    return map;
  }

  ServicioItemsCompanion toCompanion(bool nullToAbsent) {
    return ServicioItemsCompanion(
      id: Value(id),
      servicioId: Value(servicioId),
      cancionId: Value(cancionId),
      orden: Value(orden),
    );
  }

  factory ServicioItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServicioItemRow(
      id: serializer.fromJson<String>(json['id']),
      servicioId: serializer.fromJson<String>(json['servicioId']),
      cancionId: serializer.fromJson<String>(json['cancionId']),
      orden: serializer.fromJson<int>(json['orden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'servicioId': serializer.toJson<String>(servicioId),
      'cancionId': serializer.toJson<String>(cancionId),
      'orden': serializer.toJson<int>(orden),
    };
  }

  ServicioItemRow copyWith({
    String? id,
    String? servicioId,
    String? cancionId,
    int? orden,
  }) => ServicioItemRow(
    id: id ?? this.id,
    servicioId: servicioId ?? this.servicioId,
    cancionId: cancionId ?? this.cancionId,
    orden: orden ?? this.orden,
  );
  ServicioItemRow copyWithCompanion(ServicioItemsCompanion data) {
    return ServicioItemRow(
      id: data.id.present ? data.id.value : this.id,
      servicioId: data.servicioId.present
          ? data.servicioId.value
          : this.servicioId,
      cancionId: data.cancionId.present ? data.cancionId.value : this.cancionId,
      orden: data.orden.present ? data.orden.value : this.orden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServicioItemRow(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('cancionId: $cancionId, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, servicioId, cancionId, orden);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServicioItemRow &&
          other.id == this.id &&
          other.servicioId == this.servicioId &&
          other.cancionId == this.cancionId &&
          other.orden == this.orden);
}

class ServicioItemsCompanion extends UpdateCompanion<ServicioItemRow> {
  final Value<String> id;
  final Value<String> servicioId;
  final Value<String> cancionId;
  final Value<int> orden;
  final Value<int> rowid;
  const ServicioItemsCompanion({
    this.id = const Value.absent(),
    this.servicioId = const Value.absent(),
    this.cancionId = const Value.absent(),
    this.orden = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServicioItemsCompanion.insert({
    required String id,
    required String servicioId,
    required String cancionId,
    required int orden,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       servicioId = Value(servicioId),
       cancionId = Value(cancionId),
       orden = Value(orden);
  static Insertable<ServicioItemRow> custom({
    Expression<String>? id,
    Expression<String>? servicioId,
    Expression<String>? cancionId,
    Expression<int>? orden,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (servicioId != null) 'servicio_id': servicioId,
      if (cancionId != null) 'cancion_id': cancionId,
      if (orden != null) 'orden': orden,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServicioItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? servicioId,
    Value<String>? cancionId,
    Value<int>? orden,
    Value<int>? rowid,
  }) {
    return ServicioItemsCompanion(
      id: id ?? this.id,
      servicioId: servicioId ?? this.servicioId,
      cancionId: cancionId ?? this.cancionId,
      orden: orden ?? this.orden,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (servicioId.present) {
      map['servicio_id'] = Variable<String>(servicioId.value);
    }
    if (cancionId.present) {
      map['cancion_id'] = Variable<String>(cancionId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServicioItemsCompanion(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('cancionId: $cancionId, ')
          ..write('orden: $orden, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CancionesTable canciones = $CancionesTable(this);
  late final $LineasEtiquetadasTable lineasEtiquetadas =
      $LineasEtiquetadasTable(this);
  late final $PalabrasTable palabras = $PalabrasTable(this);
  late final $RanurasAcordeTable ranurasAcorde = $RanurasAcordeTable(this);
  late final $AcordesInstrumentalesTable acordesInstrumentales =
      $AcordesInstrumentalesTable(this);
  late final $ServiciosTable servicios = $ServiciosTable(this);
  late final $ServicioItemsTable servicioItems = $ServicioItemsTable(this);
  late final Index idxCancionTitulo = Index(
    'idx_cancion_titulo',
    'CREATE INDEX idx_cancion_titulo ON cancion (titulo)',
  );
  late final Index idxLineaCancion = Index(
    'idx_linea_cancion',
    'CREATE INDEX idx_linea_cancion ON linea_etiquetada (cancion_id, orden)',
  );
  late final Index idxPalabraLinea = Index(
    'idx_palabra_linea',
    'CREATE INDEX idx_palabra_linea ON palabra (linea_id, orden)',
  );
  late final Index idxPalabraTexto = Index(
    'idx_palabra_texto',
    'CREATE INDEX idx_palabra_texto ON palabra (texto)',
  );
  late final Index idxRanuraPalabra = Index(
    'idx_ranura_palabra',
    'CREATE INDEX idx_ranura_palabra ON ranura_acorde (palabra_id)',
  );
  late final Index idxInstrLinea = Index(
    'idx_instr_linea',
    'CREATE INDEX idx_instr_linea ON acorde_instrumental (linea_id, orden)',
  );
  late final Index idxSrvitemServicio = Index(
    'idx_srvitem_servicio',
    'CREATE INDEX idx_srvitem_servicio ON servicio_item (servicio_id, orden)',
  );
  late final Index idxSrvitemCancion = Index(
    'idx_srvitem_cancion',
    'CREATE INDEX idx_srvitem_cancion ON servicio_item (cancion_id)',
  );
  late final SongDao songDao = SongDao(this as AppDatabase);
  late final ServiceDao serviceDao = ServiceDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    canciones,
    lineasEtiquetadas,
    palabras,
    ranurasAcorde,
    acordesInstrumentales,
    servicios,
    servicioItems,
    idxCancionTitulo,
    idxLineaCancion,
    idxPalabraLinea,
    idxPalabraTexto,
    idxRanuraPalabra,
    idxInstrLinea,
    idxSrvitemServicio,
    idxSrvitemCancion,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cancion',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('linea_etiquetada', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'linea_etiquetada',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('palabra', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'palabra',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ranura_acorde', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'linea_etiquetada',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('acorde_instrumental', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'servicio',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('servicio_item', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cancion',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('servicio_item', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CancionesTableCreateCompanionBuilder =
    CancionesCompanion Function({
      required String id,
      required String titulo,
      Value<String?> tonalidadRef,
      Value<String> escalaPreferida,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$CancionesTableUpdateCompanionBuilder =
    CancionesCompanion Function({
      Value<String> id,
      Value<String> titulo,
      Value<String?> tonalidadRef,
      Value<String> escalaPreferida,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$CancionesTableReferences
    extends BaseReferences<_$AppDatabase, $CancionesTable, CancionRow> {
  $$CancionesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LineasEtiquetadasTable, List<LineaEtiquetadaRow>>
  _lineasEtiquetadasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.lineasEtiquetadas,
        aliasName: 'cancion__id__linea_etiquetada__cancion_id',
      );

  $$LineasEtiquetadasTableProcessedTableManager get lineasEtiquetadasRefs {
    final manager = $$LineasEtiquetadasTableTableManager(
      $_db,
      $_db.lineasEtiquetadas,
    ).filter((f) => f.cancionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _lineasEtiquetadasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ServicioItemsTable, List<ServicioItemRow>>
  _servicioItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.servicioItems,
    aliasName: 'cancion__id__servicio_item__cancion_id',
  );

  $$ServicioItemsTableProcessedTableManager get servicioItemsRefs {
    final manager = $$ServicioItemsTableTableManager(
      $_db,
      $_db.servicioItems,
    ).filter((f) => f.cancionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_servicioItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CancionesTableFilterComposer
    extends Composer<_$AppDatabase, $CancionesTable> {
  $$CancionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tonalidadRef => $composableBuilder(
    column: $table.tonalidadRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get escalaPreferida => $composableBuilder(
    column: $table.escalaPreferida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lineasEtiquetadasRefs(
    Expression<bool> Function($$LineasEtiquetadasTableFilterComposer f) f,
  ) {
    final $$LineasEtiquetadasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lineasEtiquetadas,
      getReferencedColumn: (t) => t.cancionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LineasEtiquetadasTableFilterComposer(
            $db: $db,
            $table: $db.lineasEtiquetadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> servicioItemsRefs(
    Expression<bool> Function($$ServicioItemsTableFilterComposer f) f,
  ) {
    final $$ServicioItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servicioItems,
      getReferencedColumn: (t) => t.cancionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicioItemsTableFilterComposer(
            $db: $db,
            $table: $db.servicioItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CancionesTableOrderingComposer
    extends Composer<_$AppDatabase, $CancionesTable> {
  $$CancionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tonalidadRef => $composableBuilder(
    column: $table.tonalidadRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get escalaPreferida => $composableBuilder(
    column: $table.escalaPreferida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CancionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CancionesTable> {
  $$CancionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get tonalidadRef => $composableBuilder(
    column: $table.tonalidadRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get escalaPreferida => $composableBuilder(
    column: $table.escalaPreferida,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> lineasEtiquetadasRefs<T extends Object>(
    Expression<T> Function($$LineasEtiquetadasTableAnnotationComposer a) f,
  ) {
    final $$LineasEtiquetadasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.lineasEtiquetadas,
          getReferencedColumn: (t) => t.cancionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LineasEtiquetadasTableAnnotationComposer(
                $db: $db,
                $table: $db.lineasEtiquetadas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> servicioItemsRefs<T extends Object>(
    Expression<T> Function($$ServicioItemsTableAnnotationComposer a) f,
  ) {
    final $$ServicioItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servicioItems,
      getReferencedColumn: (t) => t.cancionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicioItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.servicioItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CancionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CancionesTable,
          CancionRow,
          $$CancionesTableFilterComposer,
          $$CancionesTableOrderingComposer,
          $$CancionesTableAnnotationComposer,
          $$CancionesTableCreateCompanionBuilder,
          $$CancionesTableUpdateCompanionBuilder,
          (CancionRow, $$CancionesTableReferences),
          CancionRow,
          PrefetchHooks Function({
            bool lineasEtiquetadasRefs,
            bool servicioItemsRefs,
          })
        > {
  $$CancionesTableTableManager(_$AppDatabase db, $CancionesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CancionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CancionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CancionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<String?> tonalidadRef = const Value.absent(),
                Value<String> escalaPreferida = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CancionesCompanion(
                id: id,
                titulo: titulo,
                tonalidadRef: tonalidadRef,
                escalaPreferida: escalaPreferida,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String titulo,
                Value<String?> tonalidadRef = const Value.absent(),
                Value<String> escalaPreferida = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CancionesCompanion.insert(
                id: id,
                titulo: titulo,
                tonalidadRef: tonalidadRef,
                escalaPreferida: escalaPreferida,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CancionesTable, CancionRow>(table),
                  $$CancionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({lineasEtiquetadasRefs = false, servicioItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (lineasEtiquetadasRefs) db.lineasEtiquetadas,
                    if (servicioItemsRefs) db.servicioItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (lineasEtiquetadasRefs)
                        await $_getPrefetchedDataByColumns<
                          CancionRow,
                          $CancionesTable,
                          LineaEtiquetadaRow,
                          $LineasEtiquetadasTable
                        >(
                          currentTable: table,
                          referencedTable: $$CancionesTableReferences
                              ._lineasEtiquetadasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CancionesTableReferences(
                                db,
                                table,
                                p0,
                              ).lineasEtiquetadasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cancion_id',
                          typedResults: items,
                        ),
                      if (servicioItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          CancionRow,
                          $CancionesTable,
                          ServicioItemRow,
                          $ServicioItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CancionesTableReferences
                              ._servicioItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CancionesTableReferences(
                                db,
                                table,
                                p0,
                              ).servicioItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cancion_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CancionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CancionesTable,
      CancionRow,
      $$CancionesTableFilterComposer,
      $$CancionesTableOrderingComposer,
      $$CancionesTableAnnotationComposer,
      $$CancionesTableCreateCompanionBuilder,
      $$CancionesTableUpdateCompanionBuilder,
      (CancionRow, $$CancionesTableReferences),
      CancionRow,
      PrefetchHooks Function({
        bool lineasEtiquetadasRefs,
        bool servicioItemsRefs,
      })
    >;
typedef $$LineasEtiquetadasTableCreateCompanionBuilder =
    LineasEtiquetadasCompanion Function({
      required String id,
      required String cancionId,
      required int orden,
      required String etiquetaSeccion,
      required String tipo,
      Value<int> rowid,
    });
typedef $$LineasEtiquetadasTableUpdateCompanionBuilder =
    LineasEtiquetadasCompanion Function({
      Value<String> id,
      Value<String> cancionId,
      Value<int> orden,
      Value<String> etiquetaSeccion,
      Value<String> tipo,
      Value<int> rowid,
    });

final class $$LineasEtiquetadasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LineasEtiquetadasTable,
          LineaEtiquetadaRow
        > {
  $$LineasEtiquetadasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CancionesTable _cancionIdTable(_$AppDatabase db) =>
      db.canciones.createAlias('linea_etiquetada__cancion_id__cancion__id');

  $$CancionesTableProcessedTableManager get cancionId {
    final $_column = $_itemColumn<String>('cancion_id')!;

    final manager = $$CancionesTableTableManager(
      $_db,
      $_db.canciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cancionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PalabrasTable, List<PalabraRow>>
  _palabrasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.palabras,
    aliasName: 'linea_etiquetada__id__palabra__linea_id',
  );

  $$PalabrasTableProcessedTableManager get palabrasRefs {
    final manager = $$PalabrasTableTableManager(
      $_db,
      $_db.palabras,
    ).filter((f) => f.lineaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_palabrasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AcordesInstrumentalesTable,
    List<AcordeInstrumentalRow>
  >
  _acordesInstrumentalesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.acordesInstrumentales,
        aliasName: 'linea_etiquetada__id__acorde_instrumental__linea_id',
      );

  $$AcordesInstrumentalesTableProcessedTableManager
  get acordesInstrumentalesRefs {
    final manager = $$AcordesInstrumentalesTableTableManager(
      $_db,
      $_db.acordesInstrumentales,
    ).filter((f) => f.lineaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _acordesInstrumentalesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LineasEtiquetadasTableFilterComposer
    extends Composer<_$AppDatabase, $LineasEtiquetadasTable> {
  $$LineasEtiquetadasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etiquetaSeccion => $composableBuilder(
    column: $table.etiquetaSeccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  $$CancionesTableFilterComposer get cancionId {
    final $$CancionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cancionId,
      referencedTable: $db.canciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CancionesTableFilterComposer(
            $db: $db,
            $table: $db.canciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> palabrasRefs(
    Expression<bool> Function($$PalabrasTableFilterComposer f) f,
  ) {
    final $$PalabrasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.palabras,
      getReferencedColumn: (t) => t.lineaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PalabrasTableFilterComposer(
            $db: $db,
            $table: $db.palabras,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> acordesInstrumentalesRefs(
    Expression<bool> Function($$AcordesInstrumentalesTableFilterComposer f) f,
  ) {
    final $$AcordesInstrumentalesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.acordesInstrumentales,
          getReferencedColumn: (t) => t.lineaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AcordesInstrumentalesTableFilterComposer(
                $db: $db,
                $table: $db.acordesInstrumentales,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LineasEtiquetadasTableOrderingComposer
    extends Composer<_$AppDatabase, $LineasEtiquetadasTable> {
  $$LineasEtiquetadasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etiquetaSeccion => $composableBuilder(
    column: $table.etiquetaSeccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  $$CancionesTableOrderingComposer get cancionId {
    final $$CancionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cancionId,
      referencedTable: $db.canciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CancionesTableOrderingComposer(
            $db: $db,
            $table: $db.canciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LineasEtiquetadasTableAnnotationComposer
    extends Composer<_$AppDatabase, $LineasEtiquetadasTable> {
  $$LineasEtiquetadasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<String> get etiquetaSeccion => $composableBuilder(
    column: $table.etiquetaSeccion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  $$CancionesTableAnnotationComposer get cancionId {
    final $$CancionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cancionId,
      referencedTable: $db.canciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CancionesTableAnnotationComposer(
            $db: $db,
            $table: $db.canciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> palabrasRefs<T extends Object>(
    Expression<T> Function($$PalabrasTableAnnotationComposer a) f,
  ) {
    final $$PalabrasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.palabras,
      getReferencedColumn: (t) => t.lineaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PalabrasTableAnnotationComposer(
            $db: $db,
            $table: $db.palabras,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> acordesInstrumentalesRefs<T extends Object>(
    Expression<T> Function($$AcordesInstrumentalesTableAnnotationComposer a) f,
  ) {
    final $$AcordesInstrumentalesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.acordesInstrumentales,
          getReferencedColumn: (t) => t.lineaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AcordesInstrumentalesTableAnnotationComposer(
                $db: $db,
                $table: $db.acordesInstrumentales,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LineasEtiquetadasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LineasEtiquetadasTable,
          LineaEtiquetadaRow,
          $$LineasEtiquetadasTableFilterComposer,
          $$LineasEtiquetadasTableOrderingComposer,
          $$LineasEtiquetadasTableAnnotationComposer,
          $$LineasEtiquetadasTableCreateCompanionBuilder,
          $$LineasEtiquetadasTableUpdateCompanionBuilder,
          (LineaEtiquetadaRow, $$LineasEtiquetadasTableReferences),
          LineaEtiquetadaRow,
          PrefetchHooks Function({
            bool cancionId,
            bool palabrasRefs,
            bool acordesInstrumentalesRefs,
          })
        > {
  $$LineasEtiquetadasTableTableManager(
    _$AppDatabase db,
    $LineasEtiquetadasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LineasEtiquetadasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LineasEtiquetadasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LineasEtiquetadasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cancionId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<String> etiquetaSeccion = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LineasEtiquetadasCompanion(
                id: id,
                cancionId: cancionId,
                orden: orden,
                etiquetaSeccion: etiquetaSeccion,
                tipo: tipo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cancionId,
                required int orden,
                required String etiquetaSeccion,
                required String tipo,
                Value<int> rowid = const Value.absent(),
              }) => LineasEtiquetadasCompanion.insert(
                id: id,
                cancionId: cancionId,
                orden: orden,
                etiquetaSeccion: etiquetaSeccion,
                tipo: tipo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LineasEtiquetadasTable, LineaEtiquetadaRow>(
                    table,
                  ),
                  $$LineasEtiquetadasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                cancionId = false,
                palabrasRefs = false,
                acordesInstrumentalesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (palabrasRefs) db.palabras,
                    if (acordesInstrumentalesRefs) db.acordesInstrumentales,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (cancionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cancionId,
                                    referencedTable:
                                        $$LineasEtiquetadasTableReferences
                                            ._cancionIdTable(db),
                                    referencedColumn:
                                        $$LineasEtiquetadasTableReferences
                                            ._cancionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (palabrasRefs)
                        await $_getPrefetchedDataByColumns<
                          LineaEtiquetadaRow,
                          $LineasEtiquetadasTable,
                          PalabraRow,
                          $PalabrasTable
                        >(
                          currentTable: table,
                          referencedTable: $$LineasEtiquetadasTableReferences
                              ._palabrasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LineasEtiquetadasTableReferences(
                                db,
                                table,
                                p0,
                              ).palabrasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'linea_id',
                          typedResults: items,
                        ),
                      if (acordesInstrumentalesRefs)
                        await $_getPrefetchedDataByColumns<
                          LineaEtiquetadaRow,
                          $LineasEtiquetadasTable,
                          AcordeInstrumentalRow,
                          $AcordesInstrumentalesTable
                        >(
                          currentTable: table,
                          referencedTable: $$LineasEtiquetadasTableReferences
                              ._acordesInstrumentalesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LineasEtiquetadasTableReferences(
                                db,
                                table,
                                p0,
                              ).acordesInstrumentalesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'linea_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LineasEtiquetadasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LineasEtiquetadasTable,
      LineaEtiquetadaRow,
      $$LineasEtiquetadasTableFilterComposer,
      $$LineasEtiquetadasTableOrderingComposer,
      $$LineasEtiquetadasTableAnnotationComposer,
      $$LineasEtiquetadasTableCreateCompanionBuilder,
      $$LineasEtiquetadasTableUpdateCompanionBuilder,
      (LineaEtiquetadaRow, $$LineasEtiquetadasTableReferences),
      LineaEtiquetadaRow,
      PrefetchHooks Function({
        bool cancionId,
        bool palabrasRefs,
        bool acordesInstrumentalesRefs,
      })
    >;
typedef $$PalabrasTableCreateCompanionBuilder =
    PalabrasCompanion Function({
      required String id,
      required String lineaId,
      required int orden,
      required String texto,
      Value<int> rowid,
    });
typedef $$PalabrasTableUpdateCompanionBuilder =
    PalabrasCompanion Function({
      Value<String> id,
      Value<String> lineaId,
      Value<int> orden,
      Value<String> texto,
      Value<int> rowid,
    });

final class $$PalabrasTableReferences
    extends BaseReferences<_$AppDatabase, $PalabrasTable, PalabraRow> {
  $$PalabrasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LineasEtiquetadasTable _lineaIdTable(_$AppDatabase db) => db
      .lineasEtiquetadas
      .createAlias('palabra__linea_id__linea_etiquetada__id');

  $$LineasEtiquetadasTableProcessedTableManager get lineaId {
    final $_column = $_itemColumn<String>('linea_id')!;

    final manager = $$LineasEtiquetadasTableTableManager(
      $_db,
      $_db.lineasEtiquetadas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lineaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RanurasAcordeTable, List<RanuraAcordeRow>>
  _ranurasAcordeRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ranurasAcorde,
    aliasName: 'palabra__id__ranura_acorde__palabra_id',
  );

  $$RanurasAcordeTableProcessedTableManager get ranurasAcordeRefs {
    final manager = $$RanurasAcordeTableTableManager(
      $_db,
      $_db.ranurasAcorde,
    ).filter((f) => f.palabraId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ranurasAcordeRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PalabrasTableFilterComposer
    extends Composer<_$AppDatabase, $PalabrasTable> {
  $$PalabrasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get texto => $composableBuilder(
    column: $table.texto,
    builder: (column) => ColumnFilters(column),
  );

  $$LineasEtiquetadasTableFilterComposer get lineaId {
    final $$LineasEtiquetadasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lineaId,
      referencedTable: $db.lineasEtiquetadas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LineasEtiquetadasTableFilterComposer(
            $db: $db,
            $table: $db.lineasEtiquetadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ranurasAcordeRefs(
    Expression<bool> Function($$RanurasAcordeTableFilterComposer f) f,
  ) {
    final $$RanurasAcordeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ranurasAcorde,
      getReferencedColumn: (t) => t.palabraId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RanurasAcordeTableFilterComposer(
            $db: $db,
            $table: $db.ranurasAcorde,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PalabrasTableOrderingComposer
    extends Composer<_$AppDatabase, $PalabrasTable> {
  $$PalabrasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get texto => $composableBuilder(
    column: $table.texto,
    builder: (column) => ColumnOrderings(column),
  );

  $$LineasEtiquetadasTableOrderingComposer get lineaId {
    final $$LineasEtiquetadasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lineaId,
      referencedTable: $db.lineasEtiquetadas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LineasEtiquetadasTableOrderingComposer(
            $db: $db,
            $table: $db.lineasEtiquetadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PalabrasTableAnnotationComposer
    extends Composer<_$AppDatabase, $PalabrasTable> {
  $$PalabrasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<String> get texto =>
      $composableBuilder(column: $table.texto, builder: (column) => column);

  $$LineasEtiquetadasTableAnnotationComposer get lineaId {
    final $$LineasEtiquetadasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.lineaId,
          referencedTable: $db.lineasEtiquetadas,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LineasEtiquetadasTableAnnotationComposer(
                $db: $db,
                $table: $db.lineasEtiquetadas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> ranurasAcordeRefs<T extends Object>(
    Expression<T> Function($$RanurasAcordeTableAnnotationComposer a) f,
  ) {
    final $$RanurasAcordeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ranurasAcorde,
      getReferencedColumn: (t) => t.palabraId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RanurasAcordeTableAnnotationComposer(
            $db: $db,
            $table: $db.ranurasAcorde,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PalabrasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PalabrasTable,
          PalabraRow,
          $$PalabrasTableFilterComposer,
          $$PalabrasTableOrderingComposer,
          $$PalabrasTableAnnotationComposer,
          $$PalabrasTableCreateCompanionBuilder,
          $$PalabrasTableUpdateCompanionBuilder,
          (PalabraRow, $$PalabrasTableReferences),
          PalabraRow,
          PrefetchHooks Function({bool lineaId, bool ranurasAcordeRefs})
        > {
  $$PalabrasTableTableManager(_$AppDatabase db, $PalabrasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PalabrasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PalabrasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PalabrasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> lineaId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<String> texto = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PalabrasCompanion(
                id: id,
                lineaId: lineaId,
                orden: orden,
                texto: texto,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String lineaId,
                required int orden,
                required String texto,
                Value<int> rowid = const Value.absent(),
              }) => PalabrasCompanion.insert(
                id: id,
                lineaId: lineaId,
                orden: orden,
                texto: texto,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PalabrasTable, PalabraRow>(table),
                  $$PalabrasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({lineaId = false, ranurasAcordeRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ranurasAcordeRefs) db.ranurasAcorde,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (lineaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.lineaId,
                                    referencedTable: $$PalabrasTableReferences
                                        ._lineaIdTable(db),
                                    referencedColumn: $$PalabrasTableReferences
                                        ._lineaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ranurasAcordeRefs)
                        await $_getPrefetchedDataByColumns<
                          PalabraRow,
                          $PalabrasTable,
                          RanuraAcordeRow,
                          $RanurasAcordeTable
                        >(
                          currentTable: table,
                          referencedTable: $$PalabrasTableReferences
                              ._ranurasAcordeRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PalabrasTableReferences(
                                db,
                                table,
                                p0,
                              ).ranurasAcordeRefs,
                          currentColumn: 'id',
                          referencedColumn: 'palabra_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PalabrasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PalabrasTable,
      PalabraRow,
      $$PalabrasTableFilterComposer,
      $$PalabrasTableOrderingComposer,
      $$PalabrasTableAnnotationComposer,
      $$PalabrasTableCreateCompanionBuilder,
      $$PalabrasTableUpdateCompanionBuilder,
      (PalabraRow, $$PalabrasTableReferences),
      PalabraRow,
      PrefetchHooks Function({bool lineaId, bool ranurasAcordeRefs})
    >;
typedef $$RanurasAcordeTableCreateCompanionBuilder =
    RanurasAcordeCompanion Function({
      required String id,
      required String palabraId,
      required int posicion,
      required String acordeEbnf,
      Value<int> rowid,
    });
typedef $$RanurasAcordeTableUpdateCompanionBuilder =
    RanurasAcordeCompanion Function({
      Value<String> id,
      Value<String> palabraId,
      Value<int> posicion,
      Value<String> acordeEbnf,
      Value<int> rowid,
    });

final class $$RanurasAcordeTableReferences
    extends
        BaseReferences<_$AppDatabase, $RanurasAcordeTable, RanuraAcordeRow> {
  $$RanurasAcordeTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PalabrasTable _palabraIdTable(_$AppDatabase db) =>
      db.palabras.createAlias('ranura_acorde__palabra_id__palabra__id');

  $$PalabrasTableProcessedTableManager get palabraId {
    final $_column = $_itemColumn<String>('palabra_id')!;

    final manager = $$PalabrasTableTableManager(
      $_db,
      $_db.palabras,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_palabraIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RanurasAcordeTableFilterComposer
    extends Composer<_$AppDatabase, $RanurasAcordeTable> {
  $$RanurasAcordeTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get posicion => $composableBuilder(
    column: $table.posicion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acordeEbnf => $composableBuilder(
    column: $table.acordeEbnf,
    builder: (column) => ColumnFilters(column),
  );

  $$PalabrasTableFilterComposer get palabraId {
    final $$PalabrasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.palabraId,
      referencedTable: $db.palabras,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PalabrasTableFilterComposer(
            $db: $db,
            $table: $db.palabras,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RanurasAcordeTableOrderingComposer
    extends Composer<_$AppDatabase, $RanurasAcordeTable> {
  $$RanurasAcordeTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get posicion => $composableBuilder(
    column: $table.posicion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acordeEbnf => $composableBuilder(
    column: $table.acordeEbnf,
    builder: (column) => ColumnOrderings(column),
  );

  $$PalabrasTableOrderingComposer get palabraId {
    final $$PalabrasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.palabraId,
      referencedTable: $db.palabras,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PalabrasTableOrderingComposer(
            $db: $db,
            $table: $db.palabras,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RanurasAcordeTableAnnotationComposer
    extends Composer<_$AppDatabase, $RanurasAcordeTable> {
  $$RanurasAcordeTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get posicion =>
      $composableBuilder(column: $table.posicion, builder: (column) => column);

  GeneratedColumn<String> get acordeEbnf => $composableBuilder(
    column: $table.acordeEbnf,
    builder: (column) => column,
  );

  $$PalabrasTableAnnotationComposer get palabraId {
    final $$PalabrasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.palabraId,
      referencedTable: $db.palabras,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PalabrasTableAnnotationComposer(
            $db: $db,
            $table: $db.palabras,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RanurasAcordeTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RanurasAcordeTable,
          RanuraAcordeRow,
          $$RanurasAcordeTableFilterComposer,
          $$RanurasAcordeTableOrderingComposer,
          $$RanurasAcordeTableAnnotationComposer,
          $$RanurasAcordeTableCreateCompanionBuilder,
          $$RanurasAcordeTableUpdateCompanionBuilder,
          (RanuraAcordeRow, $$RanurasAcordeTableReferences),
          RanuraAcordeRow,
          PrefetchHooks Function({bool palabraId})
        > {
  $$RanurasAcordeTableTableManager(_$AppDatabase db, $RanurasAcordeTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RanurasAcordeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RanurasAcordeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RanurasAcordeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> palabraId = const Value.absent(),
                Value<int> posicion = const Value.absent(),
                Value<String> acordeEbnf = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RanurasAcordeCompanion(
                id: id,
                palabraId: palabraId,
                posicion: posicion,
                acordeEbnf: acordeEbnf,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String palabraId,
                required int posicion,
                required String acordeEbnf,
                Value<int> rowid = const Value.absent(),
              }) => RanurasAcordeCompanion.insert(
                id: id,
                palabraId: palabraId,
                posicion: posicion,
                acordeEbnf: acordeEbnf,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RanurasAcordeTable, RanuraAcordeRow>(table),
                  $$RanurasAcordeTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({palabraId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (palabraId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.palabraId,
                                referencedTable: $$RanurasAcordeTableReferences
                                    ._palabraIdTable(db),
                                referencedColumn: $$RanurasAcordeTableReferences
                                    ._palabraIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RanurasAcordeTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RanurasAcordeTable,
      RanuraAcordeRow,
      $$RanurasAcordeTableFilterComposer,
      $$RanurasAcordeTableOrderingComposer,
      $$RanurasAcordeTableAnnotationComposer,
      $$RanurasAcordeTableCreateCompanionBuilder,
      $$RanurasAcordeTableUpdateCompanionBuilder,
      (RanuraAcordeRow, $$RanurasAcordeTableReferences),
      RanuraAcordeRow,
      PrefetchHooks Function({bool palabraId})
    >;
typedef $$AcordesInstrumentalesTableCreateCompanionBuilder =
    AcordesInstrumentalesCompanion Function({
      required String id,
      required String lineaId,
      required int orden,
      required String acordeEbnf,
      Value<int> rowid,
    });
typedef $$AcordesInstrumentalesTableUpdateCompanionBuilder =
    AcordesInstrumentalesCompanion Function({
      Value<String> id,
      Value<String> lineaId,
      Value<int> orden,
      Value<String> acordeEbnf,
      Value<int> rowid,
    });

final class $$AcordesInstrumentalesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AcordesInstrumentalesTable,
          AcordeInstrumentalRow
        > {
  $$AcordesInstrumentalesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LineasEtiquetadasTable _lineaIdTable(_$AppDatabase db) => db
      .lineasEtiquetadas
      .createAlias('acorde_instrumental__linea_id__linea_etiquetada__id');

  $$LineasEtiquetadasTableProcessedTableManager get lineaId {
    final $_column = $_itemColumn<String>('linea_id')!;

    final manager = $$LineasEtiquetadasTableTableManager(
      $_db,
      $_db.lineasEtiquetadas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lineaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AcordesInstrumentalesTableFilterComposer
    extends Composer<_$AppDatabase, $AcordesInstrumentalesTable> {
  $$AcordesInstrumentalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acordeEbnf => $composableBuilder(
    column: $table.acordeEbnf,
    builder: (column) => ColumnFilters(column),
  );

  $$LineasEtiquetadasTableFilterComposer get lineaId {
    final $$LineasEtiquetadasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lineaId,
      referencedTable: $db.lineasEtiquetadas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LineasEtiquetadasTableFilterComposer(
            $db: $db,
            $table: $db.lineasEtiquetadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcordesInstrumentalesTableOrderingComposer
    extends Composer<_$AppDatabase, $AcordesInstrumentalesTable> {
  $$AcordesInstrumentalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acordeEbnf => $composableBuilder(
    column: $table.acordeEbnf,
    builder: (column) => ColumnOrderings(column),
  );

  $$LineasEtiquetadasTableOrderingComposer get lineaId {
    final $$LineasEtiquetadasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lineaId,
      referencedTable: $db.lineasEtiquetadas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LineasEtiquetadasTableOrderingComposer(
            $db: $db,
            $table: $db.lineasEtiquetadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcordesInstrumentalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcordesInstrumentalesTable> {
  $$AcordesInstrumentalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<String> get acordeEbnf => $composableBuilder(
    column: $table.acordeEbnf,
    builder: (column) => column,
  );

  $$LineasEtiquetadasTableAnnotationComposer get lineaId {
    final $$LineasEtiquetadasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.lineaId,
          referencedTable: $db.lineasEtiquetadas,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LineasEtiquetadasTableAnnotationComposer(
                $db: $db,
                $table: $db.lineasEtiquetadas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$AcordesInstrumentalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcordesInstrumentalesTable,
          AcordeInstrumentalRow,
          $$AcordesInstrumentalesTableFilterComposer,
          $$AcordesInstrumentalesTableOrderingComposer,
          $$AcordesInstrumentalesTableAnnotationComposer,
          $$AcordesInstrumentalesTableCreateCompanionBuilder,
          $$AcordesInstrumentalesTableUpdateCompanionBuilder,
          (AcordeInstrumentalRow, $$AcordesInstrumentalesTableReferences),
          AcordeInstrumentalRow,
          PrefetchHooks Function({bool lineaId})
        > {
  $$AcordesInstrumentalesTableTableManager(
    _$AppDatabase db,
    $AcordesInstrumentalesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcordesInstrumentalesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AcordesInstrumentalesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcordesInstrumentalesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> lineaId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<String> acordeEbnf = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcordesInstrumentalesCompanion(
                id: id,
                lineaId: lineaId,
                orden: orden,
                acordeEbnf: acordeEbnf,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String lineaId,
                required int orden,
                required String acordeEbnf,
                Value<int> rowid = const Value.absent(),
              }) => AcordesInstrumentalesCompanion.insert(
                id: id,
                lineaId: lineaId,
                orden: orden,
                acordeEbnf: acordeEbnf,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AcordesInstrumentalesTable,
                    AcordeInstrumentalRow
                  >(table),
                  $$AcordesInstrumentalesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lineaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (lineaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lineaId,
                                referencedTable:
                                    $$AcordesInstrumentalesTableReferences
                                        ._lineaIdTable(db),
                                referencedColumn:
                                    $$AcordesInstrumentalesTableReferences
                                        ._lineaIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AcordesInstrumentalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcordesInstrumentalesTable,
      AcordeInstrumentalRow,
      $$AcordesInstrumentalesTableFilterComposer,
      $$AcordesInstrumentalesTableOrderingComposer,
      $$AcordesInstrumentalesTableAnnotationComposer,
      $$AcordesInstrumentalesTableCreateCompanionBuilder,
      $$AcordesInstrumentalesTableUpdateCompanionBuilder,
      (AcordeInstrumentalRow, $$AcordesInstrumentalesTableReferences),
      AcordeInstrumentalRow,
      PrefetchHooks Function({bool lineaId})
    >;
typedef $$ServiciosTableCreateCompanionBuilder =
    ServiciosCompanion Function({
      required String id,
      required String nombre,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ServiciosTableUpdateCompanionBuilder =
    ServiciosCompanion Function({
      Value<String> id,
      Value<String> nombre,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$ServiciosTableReferences
    extends BaseReferences<_$AppDatabase, $ServiciosTable, ServicioRow> {
  $$ServiciosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ServicioItemsTable, List<ServicioItemRow>>
  _servicioItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.servicioItems,
    aliasName: 'servicio__id__servicio_item__servicio_id',
  );

  $$ServicioItemsTableProcessedTableManager get servicioItemsRefs {
    final manager = $$ServicioItemsTableTableManager(
      $_db,
      $_db.servicioItems,
    ).filter((f) => f.servicioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_servicioItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServiciosTableFilterComposer
    extends Composer<_$AppDatabase, $ServiciosTable> {
  $$ServiciosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> servicioItemsRefs(
    Expression<bool> Function($$ServicioItemsTableFilterComposer f) f,
  ) {
    final $$ServicioItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servicioItems,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicioItemsTableFilterComposer(
            $db: $db,
            $table: $db.servicioItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiciosTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiciosTable> {
  $$ServiciosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServiciosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiciosTable> {
  $$ServiciosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> servicioItemsRefs<T extends Object>(
    Expression<T> Function($$ServicioItemsTableAnnotationComposer a) f,
  ) {
    final $$ServicioItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servicioItems,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicioItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.servicioItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiciosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiciosTable,
          ServicioRow,
          $$ServiciosTableFilterComposer,
          $$ServiciosTableOrderingComposer,
          $$ServiciosTableAnnotationComposer,
          $$ServiciosTableCreateCompanionBuilder,
          $$ServiciosTableUpdateCompanionBuilder,
          (ServicioRow, $$ServiciosTableReferences),
          ServicioRow,
          PrefetchHooks Function({bool servicioItemsRefs})
        > {
  $$ServiciosTableTableManager(_$AppDatabase db, $ServiciosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiciosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiciosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiciosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiciosCompanion(
                id: id,
                nombre: nombre,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nombre,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ServiciosCompanion.insert(
                id: id,
                nombre: nombre,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServiciosTable, ServicioRow>(table),
                  $$ServiciosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({servicioItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (servicioItemsRefs) db.servicioItems,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (servicioItemsRefs)
                    await $_getPrefetchedDataByColumns<
                      ServicioRow,
                      $ServiciosTable,
                      ServicioItemRow,
                      $ServicioItemsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ServiciosTableReferences
                          ._servicioItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ServiciosTableReferences(
                            db,
                            table,
                            p0,
                          ).servicioItemsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'servicio_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ServiciosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiciosTable,
      ServicioRow,
      $$ServiciosTableFilterComposer,
      $$ServiciosTableOrderingComposer,
      $$ServiciosTableAnnotationComposer,
      $$ServiciosTableCreateCompanionBuilder,
      $$ServiciosTableUpdateCompanionBuilder,
      (ServicioRow, $$ServiciosTableReferences),
      ServicioRow,
      PrefetchHooks Function({bool servicioItemsRefs})
    >;
typedef $$ServicioItemsTableCreateCompanionBuilder =
    ServicioItemsCompanion Function({
      required String id,
      required String servicioId,
      required String cancionId,
      required int orden,
      Value<int> rowid,
    });
typedef $$ServicioItemsTableUpdateCompanionBuilder =
    ServicioItemsCompanion Function({
      Value<String> id,
      Value<String> servicioId,
      Value<String> cancionId,
      Value<int> orden,
      Value<int> rowid,
    });

final class $$ServicioItemsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ServicioItemsTable, ServicioItemRow> {
  $$ServicioItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiciosTable _servicioIdTable(_$AppDatabase db) =>
      db.servicios.createAlias('servicio_item__servicio_id__servicio__id');

  $$ServiciosTableProcessedTableManager get servicioId {
    final $_column = $_itemColumn<String>('servicio_id')!;

    final manager = $$ServiciosTableTableManager(
      $_db,
      $_db.servicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_servicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CancionesTable _cancionIdTable(_$AppDatabase db) =>
      db.canciones.createAlias('servicio_item__cancion_id__cancion__id');

  $$CancionesTableProcessedTableManager get cancionId {
    final $_column = $_itemColumn<String>('cancion_id')!;

    final manager = $$CancionesTableTableManager(
      $_db,
      $_db.canciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cancionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ServicioItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ServicioItemsTable> {
  $$ServicioItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiciosTableFilterComposer get servicioId {
    final $$ServiciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableFilterComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CancionesTableFilterComposer get cancionId {
    final $$CancionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cancionId,
      referencedTable: $db.canciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CancionesTableFilterComposer(
            $db: $db,
            $table: $db.canciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServicioItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServicioItemsTable> {
  $$ServicioItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiciosTableOrderingComposer get servicioId {
    final $$ServiciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableOrderingComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CancionesTableOrderingComposer get cancionId {
    final $$CancionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cancionId,
      referencedTable: $db.canciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CancionesTableOrderingComposer(
            $db: $db,
            $table: $db.canciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServicioItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServicioItemsTable> {
  $$ServicioItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  $$ServiciosTableAnnotationComposer get servicioId {
    final $$ServiciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableAnnotationComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CancionesTableAnnotationComposer get cancionId {
    final $$CancionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cancionId,
      referencedTable: $db.canciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CancionesTableAnnotationComposer(
            $db: $db,
            $table: $db.canciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServicioItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServicioItemsTable,
          ServicioItemRow,
          $$ServicioItemsTableFilterComposer,
          $$ServicioItemsTableOrderingComposer,
          $$ServicioItemsTableAnnotationComposer,
          $$ServicioItemsTableCreateCompanionBuilder,
          $$ServicioItemsTableUpdateCompanionBuilder,
          (ServicioItemRow, $$ServicioItemsTableReferences),
          ServicioItemRow,
          PrefetchHooks Function({bool servicioId, bool cancionId})
        > {
  $$ServicioItemsTableTableManager(_$AppDatabase db, $ServicioItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServicioItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServicioItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServicioItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> servicioId = const Value.absent(),
                Value<String> cancionId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServicioItemsCompanion(
                id: id,
                servicioId: servicioId,
                cancionId: cancionId,
                orden: orden,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String servicioId,
                required String cancionId,
                required int orden,
                Value<int> rowid = const Value.absent(),
              }) => ServicioItemsCompanion.insert(
                id: id,
                servicioId: servicioId,
                cancionId: cancionId,
                orden: orden,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServicioItemsTable, ServicioItemRow>(table),
                  $$ServicioItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({servicioId = false, cancionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (servicioId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.servicioId,
                                referencedTable: $$ServicioItemsTableReferences
                                    ._servicioIdTable(db),
                                referencedColumn: $$ServicioItemsTableReferences
                                    ._servicioIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (cancionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cancionId,
                                referencedTable: $$ServicioItemsTableReferences
                                    ._cancionIdTable(db),
                                referencedColumn: $$ServicioItemsTableReferences
                                    ._cancionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ServicioItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServicioItemsTable,
      ServicioItemRow,
      $$ServicioItemsTableFilterComposer,
      $$ServicioItemsTableOrderingComposer,
      $$ServicioItemsTableAnnotationComposer,
      $$ServicioItemsTableCreateCompanionBuilder,
      $$ServicioItemsTableUpdateCompanionBuilder,
      (ServicioItemRow, $$ServicioItemsTableReferences),
      ServicioItemRow,
      PrefetchHooks Function({bool servicioId, bool cancionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CancionesTableTableManager get canciones =>
      $$CancionesTableTableManager(_db, _db.canciones);
  $$LineasEtiquetadasTableTableManager get lineasEtiquetadas =>
      $$LineasEtiquetadasTableTableManager(_db, _db.lineasEtiquetadas);
  $$PalabrasTableTableManager get palabras =>
      $$PalabrasTableTableManager(_db, _db.palabras);
  $$RanurasAcordeTableTableManager get ranurasAcorde =>
      $$RanurasAcordeTableTableManager(_db, _db.ranurasAcorde);
  $$AcordesInstrumentalesTableTableManager get acordesInstrumentales =>
      $$AcordesInstrumentalesTableTableManager(_db, _db.acordesInstrumentales);
  $$ServiciosTableTableManager get servicios =>
      $$ServiciosTableTableManager(_db, _db.servicios);
  $$ServicioItemsTableTableManager get servicioItems =>
      $$ServicioItemsTableTableManager(_db, _db.servicioItems);
}
