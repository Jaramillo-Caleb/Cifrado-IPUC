import 'package:flutter/foundation.dart' show immutable;

/// Value Object inmutable que representa un acorde americano validado
/// estrictamente según la gramática EBNF de CIPUC-GLO-001 (Sec. 4.1).
@immutable
class AcordeEbnf {
  static const Set<String> notasBaseValidas = {
    'C',
    'D',
    'E',
    'F',
    'G',
    'A',
    'B',
  };

  static const Set<String> alteracionesValidas = {'#', 'b'};

  static const Set<String> cualidadesValidas = {
    'm',
    '7',
    'maj7',
    'm7',
    'sus2',
    'sus4',
    '7sus4',
    'add9',
    'dim',
    'aug',
    '6',
    'm6',
    '9',
    '5',
  };

  // Orden de alternativas de cualidad de más larga a más corta para evitar
  // coincidencias parciales (ej. maj7 antes de m, 7sus4 antes de 7).
  static final RegExp _ebnfRegex = RegExp(
    r'^([A-G][#b]?)(maj7|7sus4|sus2|sus4|add9|dim|aug|m7|m6|m|7|6|9|5)?(?:/([A-G][#b]?))?$',
  );

  const AcordeEbnf._({required this.raiz, required this.cualidad, this.bajo});

  /// Raíz del acorde (NotaBase + Alteracion opcional), ej. "G", "F#", "Bb".
  final String raiz;

  /// Cualidad armónica ("" si es tríada mayor simple), ej. "m7", "maj7", "sus4".
  final String cualidad;

  /// Bajo invertido opcional (NotaBase + Alteracion opcional), ej. "F#" en "D/F#".
  final String? bajo;

  String get notaBase => raiz[0];
  String? get alteracion => raiz.length > 1 ? raiz[1] : null;

  /// Parsea y valida estrictamente un acorde EBNF.
  /// Lanza [FormatException] si no cumple la gramática formal.
  factory AcordeEbnf.parse(String raw) {
    final match = _ebnfRegex.firstMatch(raw);
    if (match == null) {
      throw FormatException('Acorde inválido según gramática EBNF: "$raw"');
    }

    final raiz = match.group(1)!;
    final cualidad = match.group(2) ?? '';
    final bajo = match.group(3);

    return AcordeEbnf._(raiz: raiz, cualidad: cualidad, bajo: bajo);
  }

  /// Retorna `null` en lugar de lanzar excepción si [raw] es inválido.
  static AcordeEbnf? tryParse(String raw) {
    try {
      return AcordeEbnf.parse(raw);
    } on FormatException {
      return null;
    }
  }

  /// Construye un acorde validando sus componentes directamente (útil desde el teclado).
  factory AcordeEbnf.fromParts({
    required String notaBase,
    String? alteracion,
    String cualidad = '',
    String? bajo,
  }) {
    final raw =
        '$notaBase${alteracion ?? ''}$cualidad${bajo != null ? '/$bajo' : ''}';
    return AcordeEbnf.parse(raw);
  }

  String formatear() => '$raiz$cualidad${bajo != null ? '/$bajo' : ''}';

  @override
  String toString() => formatear();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AcordeEbnf &&
          raiz == other.raiz &&
          cualidad == other.cualidad &&
          bajo == other.bajo;

  @override
  int get hashCode => Object.hash(raiz, cualidad, bajo);
}
