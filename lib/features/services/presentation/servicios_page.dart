import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/domain.dart';
import '../../../core/theme/app_theme.dart';
import '../viewmodel/services_viewmodel.dart';
import 'servicio_editor_page.dart';
import 'tarjetas_live_page.dart';

class ServiciosPage extends ConsumerWidget {
  const ServiciosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncServices = ref.watch(serviciosStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Servicios')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Nuevo servicio',
        onPressed: () => _showCreateServiceDialog(context, ref),
        child: const Icon(Icons.add),
      ),
      body: asyncServices.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('Error al cargar servicios: $err')),
        data: (services) {
          if (services.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.layers_outlined,
                      size: 48,
                      color: AppColors.textSecondary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Aún no tienes servicios',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Toca + para crear una lista de culto y tocar tus canciones en tarjetas.',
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
            itemCount: services.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final srv = services[index];
              final count = srv.items.length;
              final countLabel = count == 1 ? '1 canción' : '$count canciones';
              final dateLabel = _formatFecha(srv.updatedAt);
              final isFirst = index == 0;

              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _openPrimaryAction(context, srv),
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
                                srv.nombre,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$countLabel · $dateLabel',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Ejecutar servicio',
                          onPressed: () => _openLive(context, srv.id),
                          icon: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isFirst
                                  ? AppColors.primaryDark
                                  : AppColors.surfaceMuted,
                            ),
                            child: Icon(
                              Icons.play_arrow_rounded,
                              color: isFirst
                                  ? Colors.white
                                  : AppColors.primaryDark,
                              size: 24,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          tooltip: 'Opciones de servicio',
                          icon: const Icon(
                            Icons.more_vert,
                            color: AppColors.textSecondary,
                          ),
                          onSelected: (value) {
                            if (value == 'edit') {
                              _openEditor(context, srv.id);
                            } else if (value == 'rename') {
                              _showRenameDialog(context, ref, srv);
                            } else if (value == 'delete') {
                              _confirmDeleteService(context, ref, srv);
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'edit',
                              height: 48,
                              child: Text('Editar canciones y orden'),
                            ),
                            PopupMenuItem(
                              value: 'rename',
                              height: 48,
                              child: Text('Renombrar'),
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

  void _openPrimaryAction(BuildContext context, Servicio srv) {
    if (srv.items.isEmpty) {
      _openEditor(context, srv.id);
    } else {
      _openLive(context, srv.id);
    }
  }

  void _openLive(BuildContext context, String servicioId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TarjetasLivePage(servicioId: servicioId),
      ),
    );
  }

  void _openEditor(BuildContext context, String servicioId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServicioEditorPage(servicioId: servicioId),
      ),
    );
  }

  Future<void> _showCreateServiceDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final created = await showDialog<Servicio>(
      context: context,
      builder: (_) => _CreateServiceDialog(
        onCreate: (nombre) =>
            ref.read(servicesViewModelProvider).crearServicio(nombre),
      ),
    );

    if (created != null && context.mounted) {
      _openEditor(context, created.id);
    }
  }

  Future<void> _showRenameDialog(
    BuildContext context,
    WidgetRef ref,
    Servicio srv,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _RenameServiceDialog(
        initialName: srv.nombre,
        onSave: (nuevoNombre) => ref
            .read(servicesViewModelProvider)
            .renombrarServicio(srv, nuevoNombre),
      ),
    );
  }

  Future<void> _confirmDeleteService(
    BuildContext context,
    WidgetRef ref,
    Servicio srv,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          '¿Eliminar servicio?',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Se eliminará «${srv.nombre}». Tus canciones en la Biblioteca permanecerán intactas.',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: const Text(
              'Cancelar',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.danger,
              shape: const StadiumBorder(),
            ),
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(servicesViewModelProvider).eliminarServicio(srv.id);
    }
  }

  String _formatFecha(int millis) {
    final dt = DateTime.fromMillisecondsSinceEpoch(millis);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(dt.year, dt.month, dt.day);
    final diff = today.difference(date).inDays;
    if (diff == 0) return 'Hoy';
    if (diff == 1) return 'Ayer';
    const meses = [
      'ene',
      'feb',
      'mar',
      'abr',
      'may',
      'jun',
      'jul',
      'ago',
      'sep',
      'oct',
      'nov',
      'dic',
    ];
    return '${dt.day.toString().padLeft(2, '0')} ${meses[dt.month - 1]}';
  }
}

class _CreateServiceDialog extends StatefulWidget {
  const _CreateServiceDialog({required this.onCreate});

  final Future<Servicio> Function(String nombre) onCreate;

  @override
  State<_CreateServiceDialog> createState() => _CreateServiceDialogState();
}

class _CreateServiceDialogState extends State<_CreateServiceDialog> {
  final TextEditingController _ctrl = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text(
        'Nuevo servicio',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          hintText: 'Ej. Culto Dominical',
          errorText: _error,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancelar',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primaryDark,
            shape: const StadiumBorder(),
          ),
          onPressed: () async {
            if (_ctrl.text.trim().isEmpty) {
              setState(() => _error = 'Ingresa un nombre para el servicio.');
              return;
            }
            final srv = await widget.onCreate(_ctrl.text);
            if (context.mounted) Navigator.of(context).pop(srv);
          },
          child: const Text('Crear'),
        ),
      ],
    );
  }
}

class _RenameServiceDialog extends StatefulWidget {
  const _RenameServiceDialog({required this.initialName, required this.onSave});

  final String initialName;
  final Future<void> Function(String nuevoNombre) onSave;

  @override
  State<_RenameServiceDialog> createState() => _RenameServiceDialogState();
}

class _RenameServiceDialogState extends State<_RenameServiceDialog> {
  late final TextEditingController _ctrl = TextEditingController(
    text: widget.initialName,
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text(
        'Renombrar servicio',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancelar',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primaryDark,
            shape: const StadiumBorder(),
          ),
          onPressed: () async {
            await widget.onSave(_ctrl.text);
            if (context.mounted) Navigator.of(context).pop();
          },
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
