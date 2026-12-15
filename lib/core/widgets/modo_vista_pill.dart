import 'package:flutter/material.dart';

import '../domain/domain.dart';
import '../theme/app_theme.dart';

/// Selector tipo píldora desplegable para conmutar los Modos de Visualización
/// sin modificar datos persistidos (RF-13, RN-04, RNF-04).
class ModoVistaPill extends StatelessWidget {
  const ModoVistaPill({
    super.key,
    required this.currentMode,
    required this.availableModes,
    required this.onChanged,
  });

  final ModoVista currentMode;
  final List<ModoVista> availableModes;
  final ValueChanged<ModoVista> onChanged;

  @override
  Widget build(BuildContext context) {
    final isDarkPill = currentMode != ModoVista.letraAcordes;

    return PopupMenuButton<ModoVista>(
      tooltip: '',
      initialValue: currentMode,
      onSelected: onChanged,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (context) => [
        for (final mode in availableModes)
          PopupMenuItem<ModoVista>(
            value: mode,
            height: 48,
            child: Row(
              children: [
                Icon(
                  mode == currentMode
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: 18,
                  color: mode == currentMode
                      ? AppColors.chordAmber
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: 10),
                Text(
                  mode.label,
                  style: TextStyle(
                    fontWeight: mode == currentMode
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
      ],
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isDarkPill ? AppColors.primaryDark : AppColors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDarkPill ? AppColors.primaryDark : AppColors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  currentMode.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isDarkPill ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.arrow_drop_down,
                  size: 18,
                  color: isDarkPill ? Colors.white : AppColors.textPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
