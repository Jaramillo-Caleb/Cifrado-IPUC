import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/domain.dart';
import '../../../core/theme/app_theme.dart';
import '../viewmodel/songs_viewmodel.dart';
import 'cancion_lectura_page.dart';

class BibliotecaPage extends ConsumerWidget {
  const BibliotecaPage({
    super.key,
    required this.onCreateSong,
    required this.onEditSong,
  });

  final VoidCallback onCreateSong;
  final void Function(String cancionId) onEditSong;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSongs = ref.watch(cancionesStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Canciones')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Nueva canción',
        onPressed: onCreateSong,
        child: const Icon(Icons.add),
      ),
      body: asyncSongs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (songs) {
          if (songs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.music_note_outlined,
                      size: 48,
                      color: AppColors.textSecondary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Tu biblioteca está vacía',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Toca el botón + para crear tu primera canción con acordes anclados.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: songs.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final song = songs[index];
              final secCount = song.cantidadSecciones;
              final secLabel = secCount == 1
                  ? '1 sección'
                  : '$secCount secciones';

              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => CancionLecturaPage(
                          cancionId: song.id,
                          onEditSong: onEditSong,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                song.titulo,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                secLabel,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          tooltip: 'Opciones de canción',
                          icon: const Icon(
                            Icons.more_vert,
                            color: AppColors.textSecondary,
                          ),
                          onSelected: (value) {
                            if (value == 'edit') {
                              onEditSong(song.id);
                            } else if (value == 'delete') {
                              _confirmDeleteSong(context, ref, song);
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'edit',
                              height: 48,
                              child: Text('Editar'),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              height: 48,
                              child: Text(
                                'Eliminar',
                                style: TextStyle(color: AppColors.danger),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// Flujo completo de CIPUC-SEC-03 / HU-04 / RF-04.
  Future<void> _confirmDeleteSong(
    BuildContext context,
    WidgetRef ref,
    Cancion song,
  ) async {
    final vm = ref.read(songsViewModelProvider);
    final afectados = await vm.obtenerServiciosAfectados(song.id);

    if (!context.mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final count = afectados.length;
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            '¿Eliminar canción?',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
          ),
          content: count > 0
              ? Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.45,
                      color: AppColors.textSecondary,
                    ),
                    children: [
                      TextSpan(
                        text:
                            '«${song.titulo}» está en $count ${count == 1 ? 'servicio' : 'servicios'}:\n',
                      ),
                      TextSpan(
                        text: afectados.join(' · '),
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextSpan(
                        text: count == 1
                            ? '\n\nSe quitará automáticamente de él.'
                            : '\n\nSe quitará automáticamente de todos.',
                      ),
                    ],
                  ),
                )
              : Text(
                  'Se eliminará «${song.titulo}» de tu biblioteca local.',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text(
                'Cancelar',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await vm.eliminarCancion(song.id);
    }
  }
}
