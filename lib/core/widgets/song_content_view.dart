import 'package:flutter/material.dart';

import '../domain/domain.dart';
import '../theme/app_theme.dart';
import 'word_chord_tile.dart';

/// Renderiza las Líneas Etiquetadas (TEXTO e INSTRUMENTAL) de una Canción Base
/// respetando los modos de visualización (RF-13 / RN-04).
class SongContentView extends StatelessWidget {
  const SongContentView({
    super.key,
    required this.cancion,
    required this.modoVista,
    this.showTitle = true,
  });

  final Cancion cancion;
  final ModoVista modoVista;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) ...[
          Text(
            cancion.titulo,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 16),
        ],
        if (cancion.lineas.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'Esta canción aún no tiene líneas.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          )
        else
          for (var i = 0; i < cancion.lineas.length; i++)
            _buildLinea(context, i),
      ],
    );
  }

  Widget _buildLinea(BuildContext context, int index) {
    final linea = cancion.lineas[index];
    final prevTag = index > 0
        ? cancion.lineas[index - 1].etiquetaSeccion
        : null;
    final showSectionChip = linea.etiquetaSeccion != prevTag;

    // En modo Solo letra se ocultan las líneas instrumentales (RF-13 b)
    if (modoVista == ModoVista.soloLetra && linea.esInstrumental()) {
      return const SizedBox.shrink();
    }

    if (linea.esInstrumental()) {
      return Padding(
        padding: EdgeInsets.only(top: showSectionChip ? 12 : 4, bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showSectionChip) ...[
              _SectionBadge(label: linea.etiquetaSeccion),
              const SizedBox(height: 8),
            ],
            if (linea.acordesInstr.isEmpty)
              const Text(
                'Sin acordes instrumentales',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              )
            else
              Wrap(
                spacing: 12,
                runSpacing: 6,
                children: [
                  for (final acorde in linea.acordesInstr)
                    Text(
                      acorde.acorde.formatear(),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.chordAmber,
                      ),
                    ),
                ],
              ),
          ],
        ),
      );
    }

    // Línea de tipo TEXTO
    final hasAnyChord = linea.palabras.any((p) => p.tieneAlgunAcorde());

    if (modoVista == ModoVista.soloAcordes) {
      final chordTiles = [
        for (final p in linea.palabras)
          if (p.tieneAlgunAcorde())
            WordChordTile(palabra: p, modoVista: modoVista),
      ];

      // Si una sección tiene varias líneas de texto sin acordes, conservamos
      // al menos el badge de la sección si corresponde.
      return Padding(
        padding: EdgeInsets.only(top: showSectionChip ? 12 : 2, bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showSectionChip) ...[
              _SectionBadge(label: linea.etiquetaSeccion),
              const SizedBox(height: 8),
            ],
            if (chordTiles.isNotEmpty)
              Wrap(spacing: 10, runSpacing: 6, children: chordTiles),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: showSectionChip ? 12 : 4, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showSectionChip) ...[
            _SectionBadge(label: linea.etiquetaSeccion),
            const SizedBox(height: 8),
          ],
          Wrap(
            spacing: 6,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              for (final palabra in linea.palabras)
                WordChordTile(
                  palabra: palabra,
                  modoVista: modoVista,
                  reserveChordRowSpace: hasAnyChord,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionBadge extends StatelessWidget {
  const _SectionBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final normalized = label.startsWith('[') ? label : '[$label]';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        normalized,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
