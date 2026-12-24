import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/domain.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/word_chord_tile.dart';
import '../viewmodel/editor_state.dart';
import '../viewmodel/editor_viewmodel.dart';
import 'widgets/teclado_acordes_widget.dart';

enum _ExitAction { discard, keepEditing, save }

class EditorDualPage extends ConsumerStatefulWidget {
  const EditorDualPage({super.key, this.cancionId});

  final String? cancionId;

  @override
  ConsumerState<EditorDualPage> createState() => _EditorDualPageState();
}

class _EditorDualPageState extends ConsumerState<EditorDualPage> {
  final TextEditingController _tituloCtrl = TextEditingController();
  final Map<String, TextEditingController> _sectionCtrls = {};
  bool _controllersSeeded = false;
  bool _isConfirmingExit = false;

  @override
  void dispose() {
    _tituloCtrl.dispose();
    for (final c in _sectionCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _controllerForSection(SeccionDraft sec) {
    return _sectionCtrls.putIfAbsent(
      sec.id,
      () => TextEditingController(text: sec.textoMultilinea),
    );
  }

  void _syncControllersOnce(EditorState state) {
    if (_controllersSeeded || state.isLoading) return;
    _tituloCtrl.text = state.titulo;
    for (final sec in state.secciones) {
      if (!sec.esInstrumental) {
        _controllerForSection(sec).text = sec.textoMultilinea;
      }
    }
    _controllersSeeded = true;
  }

  /// CIPUC-SEC-01 paso 2 / RF-05: suprime el IME de Android al entrar en Modo Acordes.
  void _switchMode(EditorViewModel vm, bool toAcordes) {
    if (toAcordes) {
      FocusManager.instance.primaryFocus?.unfocus();
      FocusScope.of(context).unfocus();
    }
    vm.cambiarModo(modoAcordes: toAcordes);
  }

  Future<void> _handleUnsavedExit(
    BuildContext context,
    EditorViewModel vm,
  ) async {
    _isConfirmingExit = true;
    final action = await showDialog<_ExitAction>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Cambios sin guardar'),
        content: const Text(
          'Tienes modificaciones pendientes en esta canción. ¿Deseas guardarlas antes de salir?',
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: () => Navigator.of(dialogCtx).pop(_ExitAction.discard),
            child: const Text(
              'Descartar',
              style: TextStyle(
                color: AppColors.danger,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: () =>
                Navigator.of(dialogCtx).pop(_ExitAction.keepEditing),
            child: const Text('Seguir editando'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: const Size(48, 48),
              backgroundColor: AppColors.primaryDark,
            ),
            onPressed: () => Navigator.of(dialogCtx).pop(_ExitAction.save),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
    _isConfirmingExit = false;

    if (!context.mounted) return;

    if (action == _ExitAction.discard) {
      Navigator.of(context).pop();
    } else if (action == _ExitAction.save) {
      final ok = await vm.guardarCancion();
      if (ok && context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = editorViewModelProvider(widget.cancionId);
    final state = ref.watch(provider);
    final vm = ref.read(provider.notifier);

    _syncControllersOnce(state);

    if (state.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return PopScope(
      canPop: !state.isDirty && !state.isSaving,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _isConfirmingExit || state.isSaving) return;

        await _handleUnsavedExit(context, vm);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.cancionId == null ? 'Nueva canción' : 'Editar canción',
          ),
          actions: [
            TextButton(
              onPressed: state.isSaving
                  ? null
                  : () async {
                      final ok = await vm.guardarCancion();
                      if (ok && context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
              child: const Text(
                'Guardar',
                style: TextStyle(
                  color: AppColors.chordAmber,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // Interruptor explícito Modo Letra / Modo Acordes (UI-02, RF-05, RNF-04)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: _ModeSegmentedBar(
                modoAcordes: state.modoAcordes,
                onSelectLetra: () => _switchMode(vm, false),
                onSelectAcordes: () => _switchMode(vm, true),
              ),
            ),
            if (state.errorMessage != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.danger.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    state.errorMessage!,
                    style: const TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            Expanded(
              child: state.modoAcordes
                  ? _buildModoAcordes(state, vm)
                  : _buildModoLetra(state, vm),
            ),
            if (state.modoAcordes && state.keyboardVisible)
              _buildTeclado(state, vm),
          ],
        ),
      ),
    );
  }

  Widget _buildModoLetra(EditorState state, EditorViewModel vm) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
      children: [
        TextField(
          controller: _tituloCtrl,
          onChanged: vm.actualizarTitulo,
          textCapitalization: TextCapitalization.sentences,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: 'Título de la canción',
            filled: true,
            fillColor: AppColors.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.primaryDark),
            ),
          ),
        ),
        const SizedBox(height: 16),

        for (final sec in state.secciones) ...[
          Row(
            children: [
              _SectionChip(
                label: sec.esInstrumental
                    ? '[${sec.etiqueta}] Instr.'
                    : '[${sec.etiqueta}]',
              ),
              const Spacer(),
              if (state.secciones.length > 1)
                IconButton(
                  tooltip: 'Quitar sección',
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: AppColors.textSecondary,
                  ),
                  onPressed: () => vm.eliminarSeccion(sec.id),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (sec.esInstrumental)
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                _switchMode(vm, true);
                vm.seleccionarLineaInstrumental(
                  sec.lineaInstrumental!.id,
                  acordeIndex: sec.lineaInstrumental!.acordesInstr.isEmpty
                      ? null
                      : 0,
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.instrumentalBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.instrumentalBorder),
                ),
                child: Text(
                  sec.lineaInstrumental == null ||
                          sec.lineaInstrumental!.acordesInstr.isEmpty
                      ? 'Toca para agregar acordes instrumentales...'
                      : sec.lineaInstrumental!.acordesInstr
                            .map((a) => a.acorde.formatear())
                            .join('  '),
                  style: const TextStyle(
                    color: AppColors.chordAmber,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            )
          else
            TextField(
              controller: _controllerForSection(sec),
              onChanged: (v) => vm.actualizarTextoSeccion(sec.id, v),
              minLines: 4,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'Escribe o pega la letra de esta sección...',
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.all(16),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.primaryDark),
                ),
              ),
            ),
          const SizedBox(height: 16),
        ],

        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(120, 48),
              foregroundColor: AppColors.textPrimary,
              side: const BorderSide(color: AppColors.border),
              backgroundColor: AppColors.surface,
              shape: const StadiumBorder(),
            ),
            onPressed: () => _showAddSectionDialog(context, vm),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Sección'),
          ),
        ),
      ],
    );
  }

  Widget _buildModoAcordes(EditorState state, EditorViewModel vm) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final sec in state.secciones) ...[
                _SectionChip(
                  label: sec.esInstrumental
                      ? '[${sec.etiqueta}] Instr.'
                      : '[${sec.etiqueta}]',
                ),
                const SizedBox(height: 10),
                if (sec.esInstrumental)
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => vm.seleccionarLineaInstrumental(
                      sec.lineaInstrumental!.id,
                      acordeIndex: sec.lineaInstrumental!.acordesInstr.isEmpty
                          ? null
                          : 0,
                    ),
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 48),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.instrumentalBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color:
                              state.lineaInstrActivaId ==
                                  sec.lineaInstrumental?.id
                              ? AppColors.chordAmber
                              : AppColors.instrumentalBorder,
                          width:
                              state.lineaInstrActivaId ==
                                  sec.lineaInstrumental?.id
                              ? 1.5
                              : 1,
                        ),
                      ),
                      child:
                          sec.lineaInstrumental == null ||
                              sec.lineaInstrumental!.acordesInstr.isEmpty
                          ? const Text(
                              'Toca aquí para insertar acordes...',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                              ),
                            )
                          : Wrap(
                              spacing: 4,
                              runSpacing: 4,
                              children: [
                                for (
                                  var i = 0;
                                  i <
                                      sec
                                          .lineaInstrumental!
                                          .acordesInstr
                                          .length;
                                  i++
                                )
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minWidth: 48,
                                      minHeight: 48,
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () =>
                                          vm.seleccionarLineaInstrumental(
                                            sec.lineaInstrumental!.id,
                                            acordeIndex: i,
                                          ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 12,
                                        ),
                                        child: Center(
                                          widthFactor: 1,
                                          child: Text(
                                            sec
                                                .lineaInstrumental!
                                                .acordesInstr[i]
                                                .acorde
                                                .formatear(),
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  state.lineaInstrActivaId ==
                                                          sec
                                                              .lineaInstrumental!
                                                              .id &&
                                                      state.acordeInstrActivoIdx ==
                                                          i
                                                  ? AppColors.primaryDark
                                                  : AppColors.chordAmber,
                                              decoration:
                                                  state.lineaInstrActivaId ==
                                                          sec
                                                              .lineaInstrumental!
                                                              .id &&
                                                      state.acordeInstrActivoIdx ==
                                                          i
                                                  ? TextDecoration.underline
                                                  : null,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                    ),
                  )
                else if (sec.lineasTexto.isEmpty)
                  const Text(
                    'Sección sin letra. Cambia a Modo Letra para escribir.',
                    style: TextStyle(color: AppColors.textSecondary),
                  )
                else
                  for (final linea in sec.lineasTexto) ...[
                    Wrap(
                      spacing: 4,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.end,
                      children: [
                        for (final palabra in linea.palabras)
                          WordChordTile(
                            palabra: palabra,
                            modoVista: ModoVista.letraAcordes,
                            reserveChordRowSpace: true,
                            interactive: true,
                            isSelected: state.palabraActivaId == palabra.id,
                            onTap: () => vm.seleccionarPalabra(palabra.id),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTeclado(EditorState state, EditorViewModel vm) {
    final palabra = state.palabraActiva;
    if (palabra != null) {
      final AcordeEbnf? activeChord = state.ranuraActiva == 1
          ? palabra.ranura1?.acorde
          : palabra.ranura2?.acorde;

      return TecladoAcordesWidget(
        targetLabel: '«${palabra.texto}»',
        isInstrumental: false,
        initialChord: activeChord,
        ranuraActiva: state.ranuraActiva,
        hasRanura2: palabra.ranura2 != null,
        onSelectRanura: vm.seleccionarRanura,
        onEnableRanura2: vm.habilitarRanura2,
        onChordComposed: vm.asignarAcorde,
        onDeleteChord: vm.borrarAcordeActivo,
        onDone: vm.ocultarTeclado,
      );
    }

    final instr = state.lineaInstrActiva;
    if (instr != null) {
      final idx = state.acordeInstrActivoIdx;
      final activeChord =
          (idx != null && idx >= 0 && idx < instr.acordesInstr.length)
          ? instr.acordesInstr[idx].acorde
          : null;

      return TecladoAcordesWidget(
        targetLabel: '[${instr.etiquetaSeccion}] Instr.',
        isInstrumental: true,
        initialChord: activeChord,
        instrumentalChords: instr.acordesInstr,
        selectedInstrumentalIdx: idx,
        onSelectRanura: (_) {},
        onEnableRanura2: () {},
        onSelectInstrumentalIndex: (i) =>
            vm.seleccionarLineaInstrumental(instr.id, acordeIndex: i),
        onAddInstrumentalSlot: vm.prepararNuevoAcordeInstrumental,
        onChordComposed: vm.asignarAcorde,
        onDeleteChord: vm.borrarAcordeActivo,
        onDone: vm.ocultarTeclado,
      );
    }

    return const SizedBox.shrink();
  }

  Future<void> _showAddSectionDialog(
    BuildContext context,
    EditorViewModel vm,
  ) async {
    var selectedTag = 'Coro';
    var selectedTipo = TipoLinea.texto;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  28 + MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nueva sección',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final tag in kEtiquetasSeccionFormales)
                          ChoiceChip(
                            label: Text('[$tag]'),
                            selected: selectedTag == tag,
                            onSelected: (_) {
                              setSheetState(() {
                                selectedTag = tag;
                                if (tag == 'Intro' || tag == 'Instrumental') {
                                  selectedTipo = TipoLinea.instrumental;
                                }
                              });
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<TipoLinea>(
                      segments: const [
                        ButtonSegment(
                          value: TipoLinea.texto,
                          label: Text('Con letra'),
                        ),
                        ButtonSegment(
                          value: TipoLinea.instrumental,
                          label: Text('Solo instrumental'),
                        ),
                      ],
                      selected: {selectedTipo},
                      onSelectionChanged: (set) {
                        setSheetState(() => selectedTipo = set.first);
                      },
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryDark,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          vm.agregarSeccion(
                            etiqueta: selectedTag,
                            tipo: selectedTipo,
                          );
                          Navigator.of(sheetCtx).pop();
                        },
                        child: const Text('Agregar sección'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _ModeSegmentedBar extends StatelessWidget {
  const _ModeSegmentedBar({
    required this.modoAcordes,
    required this.onSelectLetra,
    required this.onSelectAcordes,
  });

  final bool modoAcordes;
  final VoidCallback onSelectLetra;
  final VoidCallback onSelectAcordes;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentButton(
              label: 'Modo Letra',
              selected: !modoAcordes,
              onTap: onSelectLetra,
            ),
          ),
          Expanded(
            child: _SegmentButton(
              label: 'Modo Acordes',
              selected: modoAcordes,
              onTap: onSelectAcordes,
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Material(
        color: selected ? AppColors.primaryDark : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionChip extends StatelessWidget {
  const _SectionChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
