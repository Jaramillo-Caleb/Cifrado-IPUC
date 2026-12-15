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
    final effectiveLyricStyle =
        lyricStyle ??
        const TextStyle(
          fontSize: 16,
          height: 1.35,
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w400,
        );

    final effectiveChordStyle =
        chordStyle ??
        const TextStyle(
          fontSize: 14,
          height: 1.2,
          color: AppColors.chordAmber,
          fontWeight: FontWeight.w700,
        );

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

        final wordWidth = _measureTextWidth(
          palabra.texto,
          effectiveLyricStyle,
          textScaler,
        );
        final c1Width = c1 == null
            ? 0.0
            : _measureTextWidth(c1, effectiveChordStyle, textScaler);
        final c2Width = c2 == null
            ? 0.0
            : _measureTextWidth(c2, effectiveChordStyle, textScaler);

        final chordsRowWidth = (c1 != null && c2 != null)
            ? c1Width + _minSlotGap + c2Width
            : c1Width + c2Width;

        final maxAvailable = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : double.infinity;
        final tileWidth = math.min(
          math.max(wordWidth, chordsRowWidth),
          maxAvailable,
        );

        final showChordRow = c1 != null || c2 != null || reserveChordRowSpace;
        final chordRowHeight = _measureLineHeight(
          effectiveChordStyle,
          textScaler,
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
          child: SizedBox(
            width: tileWidth,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showChordRow)
                  SizedBox(
                    height: chordRowHeight,
                    width: tileWidth,
                    child: (c1 == null && c2 == null)
                        ? const SizedBox.shrink()
                        : Row(
                            mainAxisAlignment: c1 != null && c2 != null
                                ? MainAxisAlignment.spaceBetween
                                : (c1 != null
                                      ? MainAxisAlignment.start
                                      : MainAxisAlignment.end),
                            children: [
                              if (c1 != null)
                                Flexible(
                                  child: Text(
                                    c1,
                                    style: effectiveChordStyle,
                                    overflow: TextOverflow.visible,
                                    softWrap: false,
                                  ),
                                ),
                              if (c1 != null && c2 != null)
                                const SizedBox(width: _minSlotGap),
                              if (c2 != null)
                                Flexible(
                                  child: Text(
                                    c2,
                                    style: effectiveChordStyle,
                                    overflow: TextOverflow.visible,
                                    softWrap: false,
                                  ),
                                ),
                            ],
                          ),
                  ),
                Text(
                  palabra.texto,
                  style: effectiveLyricStyle.copyWith(
                    fontWeight: isSelected
                        ? FontWeight.w700
                        : effectiveLyricStyle.fontWeight,
                  ),
                ),
              ],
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

  double _measureTextWidth(
    String text,
    TextStyle style,
    TextScaler textScaler,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
      maxLines: 1,
    )..layout();
    return painter.width.ceilToDouble();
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
