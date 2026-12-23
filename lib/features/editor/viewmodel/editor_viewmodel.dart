import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/data/repositories/data_providers.dart';
import '../../../core/data/repositories/song_repository.dart';
import '../../../core/domain/domain.dart';
import 'editor_state.dart';

final editorViewModelProvider = NotifierProvider.autoDispose
    .family<EditorViewModel, EditorState, String?>(EditorViewModel.new);

class EditorViewModel extends Notifier<EditorState> {
  EditorViewModel(this.initialCancionId);

  final String? initialCancionId;
  static const _uuid = Uuid();
  String _savedFingerprint = '';

  SongRepository get _repo => ref.read(songRepositoryProvider);

  @override
  EditorState build() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = initialCancionId ?? _uuid.v4();

    if (initialCancionId != null) {
      _savedFingerprint = '';
      Future.microtask(() => _cargarCancion(initialCancionId!));
      return EditorState(
        cancionId: id,
        titulo: '',
        secciones: const [],
        isPersistedInDb: true,
        createdAt: now,
        isLoading: true,
      );
    }

    final initialSecciones = [
      SeccionDraft(id: _uuid.v4(), etiqueta: 'Verso', tipo: TipoLinea.texto),
    ];
    _savedFingerprint = _computeFingerprint(
      '',
      initialSecciones,
      includeChords: true,
    );

    return EditorState(
      cancionId: id,
      titulo: '',
      secciones: initialSecciones,
      isPersistedInDb: false,
      createdAt: now,
    );
  }

  String _computeFingerprint(
    String titulo,
    List<SeccionDraft> secciones, {
    required bool includeChords,
  }) {
    final buffer = StringBuffer()..writeln(titulo.trim());
    for (final sec in secciones) {
      buffer.write('${sec.etiqueta}|${sec.tipo.name}|');
      if (sec.esInstrumental) {
        if (includeChords && sec.lineaInstrumental != null) {
          final chords = sec.lineaInstrumental!.acordesInstr
              .map((a) => a.acorde.formatear())
              .join(',');
          buffer.writeln(chords);
        } else {
          buffer.writeln('instr');
        }
      } else {
        buffer.writeln(sec.textoMultilinea);
        if (includeChords) {
          for (final linea in sec.lineasTexto) {
            for (final p in linea.palabras) {
              final r1 = p.ranura1?.acorde.formatear() ?? '';
              final r2 = p.ranura2?.acorde.formatear() ?? '';
              if (r1.isNotEmpty || r2.isNotEmpty) {
                buffer.writeln('${linea.orden}:${p.orden}=$r1/$r2');
              }
            }
          }
        }
      }
    }
    return buffer.toString();
  }

  bool _hasUnsavedChanges(
    String titulo,
    List<SeccionDraft> secciones, {
    required bool isPersistedInDb,
  }) {
    final current = _computeFingerprint(
      titulo,
      secciones,
      includeChords: !isPersistedInDb,
    );
    return current != _savedFingerprint;
  }

  Future<void> _cargarCancion(String id) async {
    final song = await _repo.getCancion(id);
    if (!ref.mounted) return;
    if (song == null) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No se encontró la canción.',
      );
      return;
    }
    final secciones = agruparLineasEnSecciones(song.id, song.lineas, _uuid);
    _savedFingerprint = _computeFingerprint(
      song.titulo,
      secciones,
      includeChords: false,
    );
    state = EditorState(
      cancionId: song.id,
      titulo: song.titulo,
      secciones: secciones,
      isPersistedInDb: true,
      createdAt: song.createdAt,
      isDirty: false,
    );
  }

  void actualizarTitulo(String value) {
    state = state.copyWith(
      titulo: value,
      isDirty: _hasUnsavedChanges(
        value,
        state.secciones,
        isPersistedInDb: state.isPersistedInDb,
      ),
      clearError: true,
    );
  }

  void cambiarModo({required bool modoAcordes}) {
    state = state.copyWith(
      modoAcordes: modoAcordes,
      clearPalabraActiva: !modoAcordes,
      clearLineaInstrActiva: !modoAcordes,
      clearAcordeInstrIdx: !modoAcordes,
      keyboardVisible: false,
      clearError: true,
    );
  }

  void actualizarTextoSeccion(String seccionId, String rawText) {
    final updated = [
      for (final sec in state.secciones)
        if (sec.id == seccionId)
          sec.copyWith(
            lineasTexto: reconciliarSeccionTexto(
              cancionId: state.cancionId,
              etiqueta: sec.etiqueta,
              rawText: rawText,
              anteriores: sec.lineasTexto,
              uuid: _uuid,
            ),
          )
        else
          sec,
    ];
    state = state.copyWith(
      secciones: updated,
      isDirty: _hasUnsavedChanges(
        state.titulo,
        updated,
        isPersistedInDb: state.isPersistedInDb,
      ),
      clearError: true,
    );
  }

  void agregarSeccion({required String etiqueta, required TipoLinea tipo}) {
    final newLineId = _uuid.v4();
    final nueva = SeccionDraft(
      id: newLineId,
      etiqueta: etiqueta,
      tipo: tipo,
      lineaInstrumental: tipo == TipoLinea.instrumental
          ? LineaEtiquetada(
              id: newLineId,
              cancionId: state.cancionId,
              orden: 0,
              etiquetaSeccion: etiqueta,
              tipo: TipoLinea.instrumental,
            )
          : null,
    );
    final updated = [...state.secciones, nueva];
    state = state.copyWith(
      secciones: updated,
      isDirty: _hasUnsavedChanges(
        state.titulo,
        updated,
        isPersistedInDb: state.isPersistedInDb,
      ),
      clearError: true,
    );
  }

  void eliminarSeccion(String seccionId) {
    if (state.secciones.length <= 1) return;
    final remaining = state.secciones.where((s) => s.id != seccionId).toList();
    state = state.copyWith(
      secciones: remaining,
      isDirty: _hasUnsavedChanges(
        state.titulo,
        remaining,
        isPersistedInDb: state.isPersistedInDb,
      ),
      clearPalabraActiva: true,
      clearLineaInstrActiva: true,
      keyboardVisible: false,
    );
  }

  /// CIPUC-SEC-01 pasos 3-4: tocar una Palabra habilita Ranura 1 por defecto.
  void seleccionarPalabra(String palabraId) {
    state = state.copyWith(
      palabraActivaId: palabraId,
      clearLineaInstrActiva: true,
      clearAcordeInstrIdx: true,
      ranuraActiva: 1,
      keyboardVisible: true,
    );
  }

  void seleccionarLineaInstrumental(String lineaId, {int? acordeIndex}) {
    state = state.copyWith(
      lineaInstrActivaId: lineaId,
      acordeInstrActivoIdx: acordeIndex,
      clearAcordeInstrIdx: acordeIndex == null,
      clearPalabraActiva: true,
      keyboardVisible: true,
    );
  }

  /// CIPUC-SEC-01 paso 7 / RF-08: habilita o conmuta Ranura 2 sobre la Palabra activa.
  void seleccionarRanura(int slot) {
    if (slot != 1 && slot != 2) return;
    state = state.copyWith(ranuraActiva: slot);
  }

  void habilitarRanura2() {
    if (state.palabraActivaId == null) return;
    state = state.copyWith(ranuraActiva: 2);
  }

  void ocultarTeclado() {
    state = state.copyWith(
      keyboardVisible: false,
      clearPalabraActiva: true,
      clearLineaInstrActiva: true,
      clearAcordeInstrIdx: true,
    );
  }

  /// CIPUC-SEC-01 pasos 6, 8-11: valida EBNF, actualiza estado y persiste ranura.
  Future<void> asignarAcorde(AcordeEbnf acorde) async {
    if (state.palabraActivaId != null) {
      await _asignarAcordeAPalabra(
        palabraId: state.palabraActivaId!,
        slot: state.ranuraActiva,
        acorde: acorde,
      );
    } else if (state.lineaInstrActivaId != null) {
      await _asignarAcordeInstrumental(
        lineaId: state.lineaInstrActivaId!,
        acorde: acorde,
      );
    }
  }

  Future<void> _asignarAcordeAPalabra({
    required String palabraId,
    required int slot,
    required AcordeEbnf acorde,
  }) async {
    final ranuraId = _uuid.v4();
    final updatedSecciones = [
      for (final sec in state.secciones)
        if (sec.esInstrumental)
          sec
        else
          sec.copyWith(
            lineasTexto: [
              for (final linea in sec.lineasTexto)
                linea.copyWith(
                  palabras: [
                    for (final p in linea.palabras)
                      if (p.id != palabraId)
                        p
                      else if (slot == 1)
                        p.copyWith(
                          ranura1: RanuraAcorde(
                            id: p.ranura1?.id ?? ranuraId,
                            palabraId: p.id,
                            posicion: 1,
                            acorde: acorde,
                          ),
                        )
                      else
                        p.copyWith(
                          ranura2: RanuraAcorde(
                            id: p.ranura2?.id ?? ranuraId,
                            palabraId: p.id,
                            posicion: 2,
                            acorde: acorde,
                          ),
                        ),
                  ],
                ),
            ],
          ),
    ];

    state = state.copyWith(
      secciones: updatedSecciones,
      isDirty: _hasUnsavedChanges(
        state.titulo,
        updatedSecciones,
        isPersistedInDb: state.isPersistedInDb,
      ),
    );

    if (state.isPersistedInDb) {
      await _repo.upsertRanuraAcorde(
        ranuraId: ranuraId,
        palabraId: palabraId,
        posicion: slot,
        acorde: acorde,
        cancionId: state.cancionId,
        updatedAt: DateTime.now().millisecondsSinceEpoch,
      );
    }
  }

  Future<void> _asignarAcordeInstrumental({
    required String lineaId,
    required AcordeEbnf acorde,
  }) async {
    List<AcordeInstrumental>? updatedInstr;
    int? nextSelectedIdx = state.acordeInstrActivoIdx;

    final updatedSecciones = [
      for (final sec in state.secciones)
        if (sec.lineaInstrumental?.id == lineaId)
          (() {
            final current = List<AcordeInstrumental>.from(
              sec.lineaInstrumental!.acordesInstr,
            );
            final idx = nextSelectedIdx;
            if (idx != null && idx >= 0 && idx < current.length) {
              current[idx] = current[idx].copyWith(acorde: acorde);
            } else {
              current.add(
                AcordeInstrumental(
                  id: _uuid.v4(),
                  lineaId: lineaId,
                  orden: current.length,
                  acorde: acorde,
                ),
              );
              nextSelectedIdx = current.length - 1;
            }
            updatedInstr = current;
            return sec.copyWith(
              lineaInstrumental: sec.lineaInstrumental!.copyWith(
                acordesInstr: current,
              ),
            );
          })()
        else
          sec,
    ];

    state = state.copyWith(
      secciones: updatedSecciones,
      acordeInstrActivoIdx: nextSelectedIdx,
      isDirty: _hasUnsavedChanges(
        state.titulo,
        updatedSecciones,
        isPersistedInDb: state.isPersistedInDb,
      ),
    );

    if (state.isPersistedInDb && updatedInstr != null) {
      await _repo.replaceAcordesInstrumentales(
        lineaId: lineaId,
        acordes: updatedInstr!,
        cancionId: state.cancionId,
        updatedAt: DateTime.now().millisecondsSinceEpoch,
      );
    }
  }

  /// Prepara un nuevo slot al final de una Línea Instrumental para insertar el siguiente acorde.
  void prepararNuevoAcordeInstrumental() {
    if (state.lineaInstrActivaId == null) return;
    state = state.copyWith(clearAcordeInstrIdx: true);
  }

  Future<void> borrarAcordeActivo() async {
    if (state.palabraActivaId != null) {
      final palabraId = state.palabraActivaId!;
      final slot = state.ranuraActiva;

      final updatedSecciones = [
        for (final sec in state.secciones)
          if (sec.esInstrumental)
            sec
          else
            sec.copyWith(
              lineasTexto: [
                for (final linea in sec.lineasTexto)
                  linea.copyWith(
                    palabras: [
                      for (final p in linea.palabras)
                        if (p.id != palabraId)
                          p
                        else if (slot == 1)
                          p.copyWith(clearRanura1: true)
                        else
                          p.copyWith(clearRanura2: true),
                    ],
                  ),
              ],
            ),
      ];

      state = state.copyWith(
        secciones: updatedSecciones,
        isDirty: _hasUnsavedChanges(
          state.titulo,
          updatedSecciones,
          isPersistedInDb: state.isPersistedInDb,
        ),
      );

      if (state.isPersistedInDb) {
        await _repo.deleteRanuraAcorde(
          palabraId: palabraId,
          posicion: slot,
          cancionId: state.cancionId,
          updatedAt: DateTime.now().millisecondsSinceEpoch,
        );
      }
    } else if (state.lineaInstrActivaId != null) {
      final lineaId = state.lineaInstrActivaId!;
      List<AcordeInstrumental>? updatedInstr;
      int? nextIdx;

      final updatedSecciones = [
        for (final sec in state.secciones)
          if (sec.lineaInstrumental?.id == lineaId)
            (() {
              final current = List<AcordeInstrumental>.from(
                sec.lineaInstrumental!.acordesInstr,
              );
              if (current.isEmpty) {
                updatedInstr = current;
                return sec;
              }
              final idxToRemove =
                  (state.acordeInstrActivoIdx != null &&
                      state.acordeInstrActivoIdx! < current.length)
                  ? state.acordeInstrActivoIdx!
                  : current.length - 1;
              current.removeAt(idxToRemove);
              final reindexed = [
                for (var i = 0; i < current.length; i++)
                  current[i].copyWith(orden: i),
              ];
              updatedInstr = reindexed;
              nextIdx = reindexed.isEmpty
                  ? null
                  : (idxToRemove >= reindexed.length
                        ? reindexed.length - 1
                        : idxToRemove);
              return sec.copyWith(
                lineaInstrumental: sec.lineaInstrumental!.copyWith(
                  acordesInstr: reindexed,
                ),
              );
            })()
          else
            sec,
      ];

      state = state.copyWith(
        secciones: updatedSecciones,
        acordeInstrActivoIdx: nextIdx,
        clearAcordeInstrIdx: nextIdx == null,
        isDirty: _hasUnsavedChanges(
          state.titulo,
          updatedSecciones,
          isPersistedInDb: state.isPersistedInDb,
        ),
      );

      if (state.isPersistedInDb && updatedInstr != null) {
        await _repo.replaceAcordesInstrumentales(
          lineaId: lineaId,
          acordes: updatedInstr!,
          cancionId: state.cancionId,
          updatedAt: DateTime.now().millisecondsSinceEpoch,
        );
      }
    }
  }

  /// Valida RF-01 (título obligatorio y al menos 1 Línea Etiquetada) y guarda
  /// atómicamente en SQLite (RNF-02).
  Future<bool> guardarCancion() async {
    final tituloLimpio = state.titulo.trim();
    if (tituloLimpio.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Ingresa un título obligatorio para la canción.',
      );
      return false;
    }

    final rawLineas = <LineaEtiquetada>[];
    for (final sec in state.secciones) {
      rawLineas.addAll(sec.toLineas());
    }

    if (rawLineas.isEmpty) {
      state = state.copyWith(
        errorMessage:
            'Agrega al menos una línea de letra o sección instrumental.',
      );
      return false;
    }

    final orderedLineas = [
      for (var i = 0; i < rawLineas.length; i++)
        rawLineas[i].copyWith(orden: i),
    ];

    state = state.copyWith(isSaving: true, clearError: true);

    final now = DateTime.now().millisecondsSinceEpoch;
    final cancion = Cancion(
      id: state.cancionId,
      titulo: tituloLimpio,
      tonalidadRef: _inferirTonalidadRef(orderedLineas),
      createdAt: state.createdAt,
      updatedAt: now,
      lineas: orderedLineas,
    );

    await _repo.guardarCancion(cancion);
    if (!ref.mounted) return true;

    _savedFingerprint = _computeFingerprint(
      tituloLimpio,
      state.secciones,
      includeChords: false,
    );
    state = state.copyWith(
      isSaving: false,
      isPersistedInDb: true,
      isDirty: false,
    );
    return true;
  }

  String? _inferirTonalidadRef(List<LineaEtiquetada> lineas) {
    for (final l in lineas) {
      if (l.esInstrumental() && l.acordesInstr.isNotEmpty) {
        return l.acordesInstr.first.acorde.formatear();
      }
      for (final p in l.palabras) {
        if (p.ranura1 != null) return p.ranura1!.acorde.formatear();
        if (p.ranura2 != null) return p.ranura2!.acorde.formatear();
      }
    }
    return null;
  }
}
