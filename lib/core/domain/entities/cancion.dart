import '../enums/domain_enums.dart';
import 'linea_etiquetada.dart';
import 'package:flutter/foundation.dart' show immutable;

@immutable
class Cancion {
  Cancion({
    required this.id,
    required this.titulo,
    this.tonalidadRef,
    this.escala = EscalaPreferida.auto,
    required this.createdAt,
    required this.updatedAt,
    List<LineaEtiquetada> lineas = const [],
  }) : lineas = List.unmodifiable(lineas) {
    if (titulo.trim().isEmpty) {
      throw ArgumentError('El título de la canción es obligatorio');
    }
    if (createdAt <= 0) throw ArgumentError('createdAt debe ser > 0');
    if (updatedAt < createdAt) {
      throw ArgumentError('updatedAt debe ser >= createdAt');
    }
  }

  final String id;
  final String titulo;
  final String? tonalidadRef;
  final EscalaPreferida escala;
  final int createdAt;
  final int updatedAt;
  final List<LineaEtiquetada> lineas;

  /// Cantidad de secciones únicas agrupadas por etiqueta contigua (para subtítulo en Biblioteca).
  int get cantidadSecciones {
    if (lineas.isEmpty) return 0;
    var count = 1;
    for (var i = 1; i < lineas.length; i++) {
      if (lineas[i].etiquetaSeccion != lineas[i - 1].etiquetaSeccion) {
        count++;
      }
    }
    return count;
  }

  Cancion agregarLinea(LineaEtiquetada linea) {
    return copyWith(lineas: [...lineas, linea]);
  }

  Cancion copyWith({
    String? id,
    String? titulo,
    String? tonalidadRef,
    bool clearTonalidadRef = false,
    EscalaPreferida? escala,
    int? createdAt,
    int? updatedAt,
    List<LineaEtiquetada>? lineas,
  }) {
    return Cancion(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      tonalidadRef: clearTonalidadRef
          ? null
          : (tonalidadRef ?? this.tonalidadRef),
      escala: escala ?? this.escala,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lineas: lineas ?? this.lineas,
    );
  }
}
