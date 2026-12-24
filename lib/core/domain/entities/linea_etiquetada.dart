import '../enums/domain_enums.dart';
import 'acorde_instrumental.dart';
import 'palabra.dart';
import 'package:flutter/foundation.dart' show immutable;

@immutable
class LineaEtiquetada {
  LineaEtiquetada({
    required this.id,
    required this.cancionId,
    required this.orden,
    required this.etiquetaSeccion,
    required this.tipo,
    List<Palabra> palabras = const [],
    List<AcordeInstrumental> acordesInstr = const [],
  }) : palabras = List.unmodifiable(palabras),
       acordesInstr = List.unmodifiable(acordesInstr) {
    if (orden < 0) throw ArgumentError('orden debe ser >= 0');
    if (etiquetaSeccion.trim().isEmpty) {
      throw ArgumentError('etiquetaSeccion no puede estar vacía');
    }
  }

  final String id;
  final String cancionId;
  final int orden;
  final String etiquetaSeccion;
  final TipoLinea tipo;
  final List<Palabra> palabras;
  final List<AcordeInstrumental> acordesInstr;

  bool esInstrumental() => tipo == TipoLinea.instrumental;

  /// Texto reconstruido de la línea (vacío si es instrumental).
  String get textoPlano => palabras.map((p) => p.texto).join(' ');

  LineaEtiquetada copyWith({
    String? id,
    String? cancionId,
    int? orden,
    String? etiquetaSeccion,
    TipoLinea? tipo,
    List<Palabra>? palabras,
    List<AcordeInstrumental>? acordesInstr,
  }) {
    return LineaEtiquetada(
      id: id ?? this.id,
      cancionId: cancionId ?? this.cancionId,
      orden: orden ?? this.orden,
      etiquetaSeccion: etiquetaSeccion ?? this.etiquetaSeccion,
      tipo: tipo ?? this.tipo,
      palabras: palabras ?? this.palabras,
      acordesInstr: acordesInstr ?? this.acordesInstr,
    );
  }
}
