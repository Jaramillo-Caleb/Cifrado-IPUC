import 'package:uuid/uuid.dart';
import '../../../core/domain/domain.dart';

/// Etiquetas formales permitidas según RF-06 y GL-02.
const List<String> kEtiquetasSeccionFormales = [
  'Intro',
  'Verso',
  'Coro',
  'Pre-Coro',
  'Puente',
  'Instrumental',
  'Final',
];

class SeccionDraft {
  const SeccionDraft({
    required this.id,
    required this.etiqueta,
    required this.tipo,
    this.lineasTexto = const [],
    this.lineaInstrumental,
  });

  final String id;
  final String etiqueta;
  final TipoLinea tipo;
  final List<LineaEtiquetada> lineasTexto;
  final LineaEtiquetada? lineaInstrumental;

  bool get esInstrumental => tipo == TipoLinea.instrumental;

  String get textoMultilinea => lineasTexto.map((l) => l.textoPlano).join('\n');

  List<LineaEtiquetada> toLineas() {
    if (esInstrumental) {
      return lineaInstrumental == null ? const [] : [lineaInstrumental!];
    }
    return lineasTexto.where((l) => l.palabras.isNotEmpty).toList();
  }

  SeccionDraft copyWith({
    String? id,
    String? etiqueta,
    TipoLinea? tipo,
    List<LineaEtiquetada>? lineasTexto,
    LineaEtiquetada? lineaInstrumental,
  }) {
    return SeccionDraft(
      id: id ?? this.id,
      etiqueta: etiqueta ?? this.etiqueta,
      tipo: tipo ?? this.tipo,
      lineasTexto: lineasTexto ?? this.lineasTexto,
      lineaInstrumental: lineaInstrumental ?? this.lineaInstrumental,
    );
  }
}

class EditorState {
  const EditorState({
    required this.cancionId,
    required this.titulo,
    required this.secciones,
    required this.isPersistedInDb,
    required this.createdAt,
    this.isLoading = false,
    this.isSaving = false,
    this.isDirty = false,
    this.modoAcordes = false,
    this.palabraActivaId,
    this.lineaInstrActivaId,
    this.acordeInstrActivoIdx,
    this.ranuraActiva = 1,
    this.keyboardVisible = false,
    this.errorMessage,
  });

  final String cancionId;
  final String titulo;
  final List<SeccionDraft> secciones;
  final bool isPersistedInDb;
  final int createdAt;
  final bool isLoading;
  final bool isSaving;
  final bool isDirty;
  final bool modoAcordes;
  final String? palabraActivaId;
  final String? lineaInstrActivaId;
  final int? acordeInstrActivoIdx;
  final int ranuraActiva; // 1 o 2
  final bool keyboardVisible;
  final String? errorMessage;

  Palabra? get palabraActiva {
    if (palabraActivaId == null) return null;
    for (final sec in secciones) {
      for (final linea in sec.lineasTexto) {
        for (final p in linea.palabras) {
          if (p.id == palabraActivaId) return p;
        }
      }
    }
    return null;
  }

  LineaEtiquetada? get lineaInstrActiva {
    if (lineaInstrActivaId == null) return null;
    for (final sec in secciones) {
      if (sec.lineaInstrumental?.id == lineaInstrActivaId) {
        return sec.lineaInstrumental;
      }
    }
    return null;
  }

  EditorState copyWith({
    String? titulo,
    List<SeccionDraft>? secciones,
    bool? isPersistedInDb,
    bool? isLoading,
    bool? isSaving,
    bool? isDirty,
    bool? modoAcordes,
    String? palabraActivaId,
    bool clearPalabraActiva = false,
    String? lineaInstrActivaId,
    bool clearLineaInstrActiva = false,
    int? acordeInstrActivoIdx,
    bool clearAcordeInstrIdx = false,
    int? ranuraActiva,
    bool? keyboardVisible,
    String? errorMessage,
    bool clearError = false,
  }) {
    return EditorState(
      cancionId: cancionId,
      titulo: titulo ?? this.titulo,
      secciones: secciones ?? this.secciones,
      isPersistedInDb: isPersistedInDb ?? this.isPersistedInDb,
      createdAt: createdAt,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isDirty: isDirty ?? this.isDirty,
      modoAcordes: modoAcordes ?? this.modoAcordes,
      palabraActivaId: clearPalabraActiva
          ? null
          : (palabraActivaId ?? this.palabraActivaId),
      lineaInstrActivaId: clearLineaInstrActiva
          ? null
          : (lineaInstrActivaId ?? this.lineaInstrActivaId),
      acordeInstrActivoIdx: clearAcordeInstrIdx
          ? null
          : (acordeInstrActivoIdx ?? this.acordeInstrActivoIdx),
      ranuraActiva: ranuraActiva ?? this.ranuraActiva,
      keyboardVisible: keyboardVisible ?? this.keyboardVisible,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Agrupa las líneas persistidas contiguas de igual etiqueta y tipo TEXTO en
/// bloques editables para Modo Letra, manteniendo cada línea INSTRUMENTAL aparte.
List<SeccionDraft> agruparLineasEnSecciones(
  String cancionId,
  List<LineaEtiquetada> lineas,
  Uuid uuid,
) {
  if (lineas.isEmpty) {
    return [
      SeccionDraft(id: uuid.v4(), etiqueta: 'Verso', tipo: TipoLinea.texto),
    ];
  }

  final result = <SeccionDraft>[];
  for (final linea in lineas) {
    if (linea.esInstrumental()) {
      result.add(
        SeccionDraft(
          id: linea.id,
          etiqueta: linea.etiquetaSeccion,
          tipo: TipoLinea.instrumental,
          lineaInstrumental: linea,
        ),
      );
      continue;
    }

    if (result.isNotEmpty &&
        !result.last.esInstrumental &&
        result.last.etiqueta == linea.etiquetaSeccion) {
      final prev = result.last;
      result[result.length - 1] = prev.copyWith(
        lineasTexto: [...prev.lineasTexto, linea],
      );
    } else {
      result.add(
        SeccionDraft(
          id: uuid.v4(),
          etiqueta: linea.etiquetaSeccion,
          tipo: TipoLinea.texto,
          lineasTexto: [linea],
        ),
      );
    }
  }
  return result;
}

/// Tokeniza el texto multilínea de una sección preservando las Ranuras de Anclaje
/// de palabras que sigan coincidiendo en la misma línea/posición.
List<LineaEtiquetada> reconciliarSeccionTexto({
  required String cancionId,
  required String etiqueta,
  required String rawText,
  required List<LineaEtiquetada> anteriores,
  required Uuid uuid,
}) {
  final rawLines = rawText
      .split('\n')
      .map((l) => l.trim())
      .where((l) => l.isNotEmpty)
      .toList();

  final result = <LineaEtiquetada>[];
  for (var lineIdx = 0; lineIdx < rawLines.length; lineIdx++) {
    final prevLine = lineIdx < anteriores.length ? anteriores[lineIdx] : null;
    final lineaId = prevLine?.id ?? uuid.v4();
    final tokens = rawLines[lineIdx]
        .split(RegExp(r'\s+'))
        .where((t) => t.isNotEmpty)
        .toList();

    final prevWords = prevLine?.palabras ?? const <Palabra>[];
    final palabras = <Palabra>[];

    for (var wIdx = 0; wIdx < tokens.length; wIdx++) {
      final token = tokens[wIdx];
      Palabra? match;

      if (wIdx < prevWords.length && prevWords[wIdx].texto == token) {
        match = prevWords[wIdx];
      } else {
        for (final candidate in prevWords) {
          if (candidate.texto == token &&
              !palabras.any((already) => already.id == candidate.id)) {
            match = candidate;
            break;
          }
        }
      }

      if (match != null) {
        palabras.add(
          match.copyWith(lineaId: lineaId, orden: wIdx, texto: token),
        );
      } else {
        palabras.add(
          Palabra(id: uuid.v4(), lineaId: lineaId, orden: wIdx, texto: token),
        );
      }
    }

    result.add(
      LineaEtiquetada(
        id: lineaId,
        cancionId: cancionId,
        orden: lineIdx,
        etiquetaSeccion: etiqueta,
        tipo: TipoLinea.texto,
        palabras: palabras,
      ),
    );
  }

  return result;
}
