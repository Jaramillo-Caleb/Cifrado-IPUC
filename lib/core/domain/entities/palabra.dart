import 'ranura_acorde.dart';
import 'package:flutter/foundation.dart' show immutable;

@immutable
class Palabra {
  Palabra({
    required this.id,
    required this.lineaId,
    required this.orden,
    required this.texto,
    this.ranura1,
    this.ranura2,
  }) {
    if (orden < 0) throw ArgumentError('orden debe ser >= 0');
    if (texto.isEmpty) throw ArgumentError('texto no puede estar vacío');
    if (ranura1 != null && ranura1!.posicion != 1) {
      throw ArgumentError('ranura1 debe tener posicion == 1');
    }
    if (ranura2 != null && ranura2!.posicion != 2) {
      throw ArgumentError('ranura2 debe tener posicion == 2');
    }
  }

  final String id;
  final String lineaId;
  final int orden;
  final String texto;
  final RanuraAcorde? ranura1;
  final RanuraAcorde? ranura2;

  bool tieneDosRanuras() => ranura1 != null && ranura2 != null;
  bool tieneAlgunAcorde() => ranura1 != null || ranura2 != null;

  Palabra copyWith({
    String? id,
    String? lineaId,
    int? orden,
    String? texto,
    RanuraAcorde? ranura1,
    bool clearRanura1 = false,
    RanuraAcorde? ranura2,
    bool clearRanura2 = false,
  }) {
    return Palabra(
      id: id ?? this.id,
      lineaId: lineaId ?? this.lineaId,
      orden: orden ?? this.orden,
      texto: texto ?? this.texto,
      ranura1: clearRanura1 ? null : (ranura1 ?? this.ranura1),
      ranura2: clearRanura2 ? null : (ranura2 ?? this.ranura2),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Palabra &&
          id == other.id &&
          lineaId == other.lineaId &&
          orden == other.orden &&
          texto == other.texto &&
          ranura1 == other.ranura1 &&
          ranura2 == other.ranura2;

  @override
  int get hashCode => Object.hash(id, lineaId, orden, texto, ranura1, ranura2);
}
