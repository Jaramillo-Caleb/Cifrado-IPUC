import '../value_objects/acorde_ebnf.dart';
import 'package:flutter/foundation.dart' show immutable;

@immutable
class RanuraAcorde {
  RanuraAcorde({
    required this.id,
    required this.palabraId,
    required this.posicion,
    required this.acorde,
  }) {
    if (posicion != 1 && posicion != 2) {
      throw ArgumentError(
        'La posición de ranura debe ser 1 o 2 (recibido: $posicion)',
      );
    }
  }

  final String id;
  final String palabraId;
  final int posicion; // 1 = Inicio (por defecto), 2 = Final (opcional)
  final AcordeEbnf acorde;

  RanuraAcorde copyWith({
    String? id,
    String? palabraId,
    int? posicion,
    AcordeEbnf? acorde,
  }) {
    return RanuraAcorde(
      id: id ?? this.id,
      palabraId: palabraId ?? this.palabraId,
      posicion: posicion ?? this.posicion,
      acorde: acorde ?? this.acorde,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RanuraAcorde &&
          id == other.id &&
          palabraId == other.palabraId &&
          posicion == other.posicion &&
          acorde == other.acorde;

  @override
  int get hashCode => Object.hash(id, palabraId, posicion, acorde);
}
