import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../domain/domain.dart';
import '../theme/app_theme.dart';

/// Unidad atómica palabra-acorde (ADR-04 / SDD Sec. 3.3.1).
/// Garantiza alineación vertical de Ranura 1 (Inicio) y Ranura 2 (Final)
/// sin modificar el texto ni usar espacios en blanco (RN-02, RNF-05).
class WordChordTile extends StatelessWidget {
  const WordChordTile({
    super.key,
    required this.palabra,
    required this.modoVista,
    this.reserveChordRowSpace = false,
    this.isSelected = false,
    this.interactive = false,
    this.onTap,
    this.lyricStyle,
    this.chordStyle,
  });

  final Palabra palabra;
  final ModoVista modoVista;

  /// Si la línea tiene al menos un acorde en otra palabra, reserva el alto de
  /// la fila superior para mantener todas las palabras en la misma línea base.
  final bool reserveChordRowSpace;
  final bool isSelected;
  final bool interactive;
  final VoidCallback? onTap;
  final TextStyle? lyricStyle;
  final TextStyle? chordStyle;

  static const double _minSlotGap = 6.0;

  @override
  Widget build(BuildContext context) {
    final baseDefaultStyle = DefaultTextStyle.of(context).style;
    final systemBold = MediaQuery.boldTextOf(context);

    final rawLyricStyle =
        lyricStyle ??
        const TextStyle(
          fontSize: 16,
          height: 1.35,
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w400,
        );

    final effectiveLyricStyle = baseDefaultStyle
        .merge(rawLyricStyle)
        .copyWith(
          fontWeight: (isSelected || systemBold)
              ? FontWeight.w700
              : rawLyricStyle.fontWeight,
        );

    final rawChordStyle =
        chordStyle ??
        const TextStyle(
          fontSize: 14,
          height: 1.2,
          color: AppColors.chordAmber,
          fontWeight: FontWeight.w700,
        );

    final effectiveChordStyle = baseDefaultStyle.merge(rawChordStyle);

    if (modoVista == ModoVista.soloLetra) {
      return _wrapInteractive(Text(palabra.texto, style: effectiveLyricStyle));
    }

    final c1 = palabra.ranura1?.acorde.formatear();
    final c2 = palabra.ranura2?.acorde.formatear();

    if (modoVista == ModoVista.soloAcordes) {
      if (c1 == null && c2 == null) return const SizedBox.shrink();
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (c1 != null) Text(c1, style: effectiveChordStyle),
          if (c1 != null && c2 != null) const SizedBox(width: 8),
          if (c2 != null) Text(c2, style: effectiveChordStyle),
        ],
      );
    }

    // ModoVista.letraAcordes
    return LayoutBuilder(
      builder: (context, constraints) {
        final textScaler = MediaQuery.textScalerOf(context);
        final horizontalPad = interactive ? 12.0 : 0.0;
        final maxAvailable = constraints.hasBoundedWidth
            ? math.max(0.0, constraints.maxWidth - horizontalPad)
            : double.infinity;

        final showChordRow = c1 != null || c2 != null || reserveChordRowSpace;
        final chordRowHeight = _measureLineHeight(
          effectiveChordStyle,
          textScaler,
        );

        Widget buildChordSlot(String chord, Alignment alignment) {
          return FittedBox(
            fit: BoxFit.scaleDown,
            alignment: alignment,
            child: Text(
              chord,
              style: effectiveChordStyle,
              softWrap: false,
              maxLines: 1,
            ),
          );
        }

        final Widget chordRow;
        if (!showChordRow) {
          chordRow = const SizedBox.shrink();
        } else if (c1 == null && c2 == null) {
          chordRow = SizedBox(height: chordRowHeight);
        } else if (c1 != null && c2 == null) {
          chordRow = ConstrainedBox(
            constraints: BoxConstraints(minHeight: chordRowHeight),
            child: Align(
              alignment: Alignment.centerLeft,
              child: buildChordSlot(c1, Alignment.centerLeft),
            ),
          );
        } else if (c1 == null && c2 != null) {
          chordRow = ConstrainedBox(
            constraints: BoxConstraints(minHeight: chordRowHeight),
            child: Align(
              alignment: Alignment.centerRight,
              child: buildChordSlot(c2, Alignment.centerRight),
            ),
          );
        } else {
          chordRow = ConstrainedBox(
            constraints: BoxConstraints(minHeight: chordRowHeight),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: buildChordSlot(c1!, Alignment.centerLeft)),
                const SizedBox(width: _minSlotGap),
                Flexible(child: buildChordSlot(c2!, Alignment.centerRight)),
              ],
            ),
          );
        }

        final lyricWidget = FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            palabra.texto,
            style: effectiveLyricStyle,
            softWrap: false,
            maxLines: 1,
          ),
        );

        final tile = Container(
          padding: interactive
              ? const EdgeInsets.symmetric(horizontal: 6, vertical: 4)
              : EdgeInsets.zero,
          decoration: isSelected
              ? BoxDecoration(
                  color: AppColors.instrumentalBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.chordAmber, width: 1.5),
                )
              : null,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxAvailable),
            child: IntrinsicWidth(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [if (showChordRow) chordRow, lyricWidget],
              ),
            ),
          ),
        );

        return _wrapInteractive(tile);
      },
    );
  }

  Widget _wrapInteractive(Widget child) {
    if (!interactive || onTap == null) return child;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48, minWidth: 32),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Align(
          alignment: Alignment.centerLeft,
          widthFactor: 1,
          child: child,
        ),
      ),
    );
  }

  double _measureLineHeight(TextStyle style, TextScaler textScaler) {
    final painter = TextPainter(
      text: TextSpan(text: 'G', style: style),
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
      maxLines: 1,
    )..layout();
    return painter.height.ceilToDouble();
  }
}
