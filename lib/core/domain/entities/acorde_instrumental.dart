import '../value_objects/acorde_ebnf.dart';
import 'package:flutter/foundation.dart' show immutable;

@immutable
class AcordeInstrumental {
  AcordeInstrumental({
    required this.id,
    required this.lineaId,
    required this.orden,
    required this.acorde,
  }) {
    if (orden < 0) throw ArgumentError('orden debe ser >= 0');
  }

  final String id;
  final String lineaId;
  final int orden;
  final AcordeEbnf acorde;

  AcordeInstrumental copyWith({
    String? id,
    String? lineaId,
    int? orden,
    AcordeEbnf? acorde,
  }) {
    return AcordeInstrumental(
      id: id ?? this.id,
      lineaId: lineaId ?? this.lineaId,
      orden: orden ?? this.orden,
      acorde: acorde ?? this.acorde,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AcordeInstrumental &&
          id == other.id &&
          lineaId == other.lineaId &&
          orden == other.orden &&
          acorde == other.acorde;

  @override
  int get hashCode => Object.hash(id, lineaId, orden, acorde);
}
