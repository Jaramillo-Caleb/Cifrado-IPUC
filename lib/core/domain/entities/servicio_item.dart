import 'cancion.dart';
import 'package:flutter/foundation.dart' show immutable;

@immutable
class ServicioItem {
  ServicioItem({
    required this.id,
    required this.servicioId,
    required this.cancionId,
    required this.orden,
    this.cancion,
  }) {
    if (orden < 0) throw ArgumentError('orden debe ser >= 0');
  }

  final String id;
  final String servicioId;
  final String cancionId;
  final int orden;
  final Cancion? cancion;

  ServicioItem copyWith({
    String? id,
    String? servicioId,
    String? cancionId,
    int? orden,
    Cancion? cancion,
  }) {
    return ServicioItem(
      id: id ?? this.id,
      servicioId: servicioId ?? this.servicioId,
      cancionId: cancionId ?? this.cancionId,
      orden: orden ?? this.orden,
      cancion: cancion ?? this.cancion,
    );
  }
}
