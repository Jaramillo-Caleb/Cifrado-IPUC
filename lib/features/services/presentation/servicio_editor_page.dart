import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/domain.dart';
import '../../../core/theme/app_theme.dart';
import '../../songs/viewmodel/songs_viewmodel.dart';
import '../viewmodel/services_viewmodel.dart';

class ServicioEditorPage extends ConsumerStatefulWidget {
  const ServicioEditorPage({super.key, required this.servicioId});

  final String servicioId;

  @override
  ConsumerState<ServicioEditorPage> createState() => _ServicioEditorPageState();
}

class _ServicioEditorPageState extends ConsumerState<ServicioEditorPage> {
  Servicio? _draft;
  bool _dirty = false;

  @override
  Widget build(BuildContext context) {
    final asyncSrv = ref.watch(servicioConCancionesProvider(widget.servicioId));

    return asyncSrv.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('Error: $err')),
      ),
      data: (loaded) {
        if (loaded == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Servicio no encontrado.')),
          );
        }

        if (!_dirty) {
          _draft = loaded;
        }
        final current = _draft!;

        return Scaffold(
          appBar: AppBar(
            title: Text(current.nombre),
            actions: [
              TextButton(
                onPressed: () async {
                  await ref
                      .read(servicesViewModelProvider)
                      .guardarServicio(current);
                  if (context.mounted) Navigator.of(context).pop();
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
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: AppColors.primaryDark,
            foregroundColor: Colors.white,
            onPressed: () => _showSongPicker(context, current),
            icon: const Icon(Icons.add),
            label: const Text('Agregar canción'),
          ),
          body: current.items.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(
                      'Este servicio aún no tiene canciones.\nToca «Agregar canción» para armar la lista.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                )
              : ReorderableListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                  itemCount: current.items.length,
                  onReorderItem: (oldIndex, newIndex) {
                    setState(() {
                      _dirty = true;
                      _draft = current.reordenar(oldIndex, newIndex);
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = current.items[index];
                    final title = item.cancion?.titulo ?? 'Canción';

                    return Padding(
                      key: ValueKey(item.id),
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          leading: CircleAvatar(
                            radius: 15,
                            backgroundColor: AppColors.surfaceMuted,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          title: Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Quitar del servicio',
                                icon: const Icon(
                                  Icons.close,
                                  color: AppColors.textSecondary,
                                ),
                                onPressed: () => _removeItem(current, index),
                              ),
                              ReorderableDragStartListener(
                                index: index,
                                child: const Padding(
                                  padding: EdgeInsets.all(8),
                                  child: Icon(
                                    Icons.drag_handle,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  void _removeItem(Servicio current, int idx) {
    final remaining = List<ServicioItem>.from(current.items)..removeAt(idx);
    final reindexed = [
      for (var i = 0; i < remaining.length; i++)
        remaining[i].copyWith(orden: i),
    ];
    setState(() {
      _dirty = true;
      _draft = current.copyWith(items: reindexed);
    });
  }

  Future<void> _showSongPicker(BuildContext context, Servicio current) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.65,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollCtrl) {
            return Consumer(
              builder: (context, ref, _) {
                final asyncSongs = ref.watch(cancionesStreamProvider);
                final vm = ref.read(servicesViewModelProvider);

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Seleccionar canciones',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(sheetCtx).pop(),
                            child: const Text(
                              'Listo',
                              style: TextStyle(
                                color: AppColors.chordAmber,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1, color: AppColors.border),
                    Expanded(
                      child: asyncSongs.when(
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (e, _) => Center(child: Text('Error: $e')),
                        data: (songs) {
                          if (songs.isEmpty) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Text(
                                  'No hay canciones en tu Biblioteca todavía.',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            );
                          }

                          return ListView.separated(
                            controller: scrollCtrl,
                            padding: const EdgeInsets.all(16),
                            itemCount: songs.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final song = songs[index];
                              final currentCount = (_draft ?? current).items
                                  .where((i) => i.cancionId == song.id)
                                  .length;

                              return Card(
                                child: ListTile(
                                  title: Text(
                                    song.titulo,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: currentCount > 0
                                      ? Text(
                                          'Agregada ($currentCount)',
                                          style: const TextStyle(
                                            color: AppColors.chordAmber,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      : null,
                                  trailing: IconButton(
                                    tooltip: 'Agregar al servicio',
                                    icon: const Icon(
                                      Icons.add_circle,
                                      color: AppColors.primaryDark,
                                      size: 28,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _dirty = true;
                                        _draft = vm.crearItemCancion(
                                          _draft ?? current,
                                          song,
                                        );
                                      });
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}
