import 'package:flutter/material.dart';

import '../../../../core/domain/domain.dart';
import '../../../../core/theme/app_theme.dart';

class TecladoAcordesWidget extends StatefulWidget {
  const TecladoAcordesWidget({
    super.key,
    required this.targetLabel,
    required this.isInstrumental,
    this.initialChord,
    this.ranuraActiva = 1,
    this.hasRanura2 = false,
    this.instrumentalChords = const [],
    this.selectedInstrumentalIdx,
    required this.onSelectRanura,
    required this.onEnableRanura2,
    this.onSelectInstrumentalIndex,
    this.onAddInstrumentalSlot,
    required this.onChordComposed,
    required this.onDeleteChord,
    required this.onDone,
  });

  final String targetLabel;
  final bool isInstrumental;
  final AcordeEbnf? initialChord;
  final int ranuraActiva;
  final bool hasRanura2;
  final List<AcordeInstrumental> instrumentalChords;
  final int? selectedInstrumentalIdx;

  final ValueChanged<int> onSelectRanura;
  final VoidCallback onEnableRanura2;
  final ValueChanged<int>? onSelectInstrumentalIndex;
  final VoidCallback? onAddInstrumentalSlot;
  final ValueChanged<AcordeEbnf> onChordComposed;
  final VoidCallback onDeleteChord;
  final VoidCallback onDone;

  @override
  State<TecladoAcordesWidget> createState() => _TecladoAcordesWidgetState();
}

class _TecladoAcordesWidgetState extends State<TecladoAcordesWidget> {
  static const _roots = ['C', 'D', 'E', 'F', 'G', 'A', 'B'];
  static const _qualities = [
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
  ];

  String? _notaBase;
  String? _alteracion;
  String _cualidad = '';
  String? _bajoBase;
  String? _bajoAlt;
  bool _editandoBajo = false;
  AcordeEbnf? _lastEmittedChord;

  @override
  void initState() {
    super.initState();
    _syncFromInitial(widget.initialChord);
  }

  @override
  void didUpdateWidget(covariant TecladoAcordesWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final targetChanged =
        oldWidget.targetLabel != widget.targetLabel ||
        oldWidget.ranuraActiva != widget.ranuraActiva ||
        oldWidget.selectedInstrumentalIdx != widget.selectedInstrumentalIdx;

    final externalChordChange =
        oldWidget.initialChord != widget.initialChord &&
        widget.initialChord != _lastEmittedChord;

    if (targetChanged || externalChordChange) {
      _syncFromInitial(widget.initialChord);
      _editandoBajo = false;
      _lastEmittedChord = null;
    }
  }

  void _syncFromInitial(AcordeEbnf? chord) {
    if (chord == null) {
      _notaBase = null;
      _alteracion = null;
      _cualidad = '';
      _bajoBase = null;
      _bajoAlt = null;
      return;
    }
    _notaBase = chord.notaBase;
    _alteracion = chord.alteracion;
    _cualidad = chord.cualidad;
    if (chord.bajo != null) {
      _bajoBase = chord.bajo![0];
      _bajoAlt = chord.bajo!.length > 1 ? chord.bajo![1] : null;
    } else {
      _bajoBase = null;
      _bajoAlt = null;
    }
  }

  void _emitIfValid() {
    if (_notaBase == null) return;
    final String? bajo = _bajoBase != null
        ? '$_bajoBase${_bajoAlt ?? ''}'
        : null;
    final chord = AcordeEbnf.fromParts(
      notaBase: _notaBase!,
      alteracion: _alteracion,
      cualidad: _cualidad,
      bajo: bajo,
    );
    _lastEmittedChord = chord;
    widget.onChordComposed(chord);
  }

  void _onTapRoot(String note) {
    setState(() {
      if (_editandoBajo) {
        _bajoBase = note;
        _bajoAlt = null;
      } else {
        _notaBase = note;
      }
    });
    _emitIfValid();
  }

  void _onTapAlteracion(String alt) {
    setState(() {
      if (_editandoBajo) {
        if (_bajoBase == null) return;
        _bajoAlt = _bajoAlt == alt ? null : alt;
      } else {
        if (_notaBase == null) return;
        _alteracion = _alteracion == alt ? null : alt;
      }
    });
    _emitIfValid();
  }

  void _onTapCualidad(String qual) {
    setState(() {
      _editandoBajo = false;
      _cualidad = _cualidad == qual ? '' : qual;
    });
    _emitIfValid();
  }

  void _onTapSlashBass() {
    if (_notaBase == null) return;
    setState(() {
      if (_bajoBase != null && !_editandoBajo) {
        // Si ya tenía bajo y vuelve a pulsar / Bajo, entra a editar o limpia si ya estaba editando
        _editandoBajo = true;
      } else if (_editandoBajo && _bajoBase != null) {
        _bajoBase = null;
        _bajoAlt = null;
        _editandoBajo = false;
        _emitIfValid();
      } else {
        _editandoBajo = !_editandoBajo;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final previewChord = _notaBase == null
        ? null
        : '$_notaBase${_alteracion ?? ''}$_cualidad${_bajoBase != null ? '/$_bajoBase${_bajoAlt ?? ''}' : ''}';

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.keyboardBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      padding: EdgeInsets.fromLTRB(
        12,
        12,
        12,
        12 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Encabezado: objetivo + preview + selector Ranura 1/2 (o secuencia Instr.)
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        widget.targetLabel,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (previewChord != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.keySurface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          previewChord,
                          style: const TextStyle(
                            color: AppColors.keyHighlightText,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (!widget.isInstrumental) ...[
                _SlotPill(
                  label: 'Ranura 1',
                  active: widget.ranuraActiva == 1,
                  enabled: true,
                  onTap: () => widget.onSelectRanura(1),
                ),
                const SizedBox(width: 6),
                _SlotPill(
                  label: 'Ranura 2',
                  active: widget.ranuraActiva == 2,
                  enabled: widget.hasRanura2 || widget.ranuraActiva == 2,
                  onTap: () => widget.onSelectRanura(2),
                ),
              ],
            ],
          ),
          if (widget.isInstrumental) ...[
            const SizedBox(height: 8),
            SizedBox(
              height: 52,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (var i = 0; i < widget.instrumentalChords.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minWidth: 48,
                          minHeight: 48,
                        ),
                        child: ChoiceChip(
                          materialTapTargetSize: MaterialTapTargetSize.padded,
                          label: Text(
                            widget.instrumentalChords[i].acorde.formatear(),
                            style: TextStyle(
                              color: widget.selectedInstrumentalIdx == i
                                  ? Colors.white
                                  : AppColors.keyHighlightText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          selected: widget.selectedInstrumentalIdx == i,
                          selectedColor: AppColors.keyAccent,
                          backgroundColor: AppColors.keySurface,
                          side: BorderSide.none,
                          onSelected: (_) =>
                              widget.onSelectInstrumentalIndex?.call(i),
                        ),
                      ),
                    ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: 48,
                      minHeight: 48,
                    ),
                    child: ActionChip(
                      materialTapTargetSize: MaterialTapTargetSize.padded,
                      avatar: const Icon(
                        Icons.add,
                        size: 16,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Nuevo',
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: AppColors.keySurface,
                      side: const BorderSide(color: AppColors.keyAccent),
                      onPressed: widget.onAddInstrumentalSlot,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (_editandoBajo)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text(
                'Modo /Bajo activo: elige nota del bajo (toca /Bajo otra vez para quitar)',
                style: TextStyle(
                  color: AppColors.keyHighlightText,
                  fontSize: 12,
                ),
              ),
            ),
          const SizedBox(height: 10),

          // Fila Notas Base (C..B) con mínimo táctil 48x48 dp (RNF-04)
          LayoutBuilder(
            builder: (context, constraints) {
              const gap = 4.0;
              final canFit7InRow = constraints.maxWidth >= (7 * 48 + 6 * gap);
              if (canFit7InRow) {
                return Row(
                  children: [
                    for (var i = 0; i < _roots.length; i++) ...[
                      Expanded(
                        child: _ChordKey(
                          label: _roots[i],
                          selected: _editandoBajo
                              ? _bajoBase == _roots[i]
                              : _notaBase == _roots[i],
                          accentText: !_editandoBajo && _notaBase == _roots[i],
                          onTap: () => _onTapRoot(_roots[i]),
                        ),
                      ),
                      if (i < _roots.length - 1) const SizedBox(width: gap),
                    ],
                  ],
                );
              }
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                alignment: WrapAlignment.center,
                children: [
                  for (final r in _roots)
                    SizedBox(
                      width: 48,
                      child: _ChordKey(
                        label: r,
                        selected: _editandoBajo
                            ? _bajoBase == r
                            : _notaBase == r,
                        onTap: () => _onTapRoot(r),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),

          // Alteraciones (#, b) + 14 Cualidades EBNF en fila horizontal deslizable o Wrap (>= 48dp)
          SizedBox(
            height: 104,
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final alt in const ['#', 'b'])
                    _ChordKey(
                      label: alt,
                      minWidth: 52,
                      selected: _editandoBajo
                          ? _bajoAlt == alt
                          : _alteracion == alt,
                      onTap: () => _onTapAlteracion(alt),
                    ),
                  for (final q in _qualities)
                    _ChordKey(
                      label: q,
                      minWidth: 56,
                      selected: !_editandoBajo && _cualidad == q,
                      onTap: () => _onTapCualidad(q),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Fila de acciones: / Bajo | + 2.ª Ranura (o + Acorde) | Borrar
          Row(
            children: [
              Expanded(
                child: _ChordKey(
                  label: '/ Bajo',
                  selected: _editandoBajo || _bajoBase != null,
                  onTap: _onTapSlashBass,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: _ChordKey(
                  label: widget.isInstrumental ? '+ Acorde' : '+ 2.ª Ranura',
                  backgroundColor: AppColors.keyAccent,
                  textColor: Colors.white,
                  onTap: widget.isInstrumental
                      ? (widget.onAddInstrumentalSlot ?? () {})
                      : widget.onEnableRanura2,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ChordKey(
                  label: 'Borrar',
                  backgroundColor: AppColors.danger,
                  textColor: Colors.white,
                  onTap: widget.onDeleteChord,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Botón Listo
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primaryDark,
                shape: const StadiumBorder(),
              ),
              onPressed: widget.onDone,
              child: const Text(
                'Listo',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SlotPill extends StatelessWidget {
  const _SlotPill({
    required this.label,
    required this.active,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool active;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
      child: Material(
        color: active ? AppColors.keyAccent : AppColors.keySurface,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: enabled
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.35),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChordKey extends StatelessWidget {
  const _ChordKey({
    required this.label,
    required this.onTap,
    this.selected = false,
    this.accentText = false,
    this.minWidth = 48,
    this.backgroundColor,
    this.textColor,
  });

  final String label;
  final VoidCallback onTap;
  final bool selected;
  final bool accentText;
  final double minWidth;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final bg =
        backgroundColor ??
        (selected ? AppColors.keyAccent : AppColors.keySurface);
    final fg =
        textColor ??
        (accentText && !selected ? AppColors.keyHighlightText : Colors.white);

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: 48, minWidth: minWidth),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: TextStyle(
                  color: fg,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
