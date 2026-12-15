import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/domain.dart';
import '../../../core/services/wakelock_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/modo_vista_pill.dart';
import '../../../core/widgets/song_content_view.dart';
import '../viewmodel/songs_viewmodel.dart';

class CancionLecturaPage extends ConsumerStatefulWidget {
  const CancionLecturaPage({
    super.key,
    required this.cancionId,
    this.onEditSong,
  });

  final String cancionId;
  final void Function(String cancionId)? onEditSong;

  @override
  ConsumerState<CancionLecturaPage> createState() => _CancionLecturaPageState();
}

class _CancionLecturaPageState extends ConsumerState<CancionLecturaPage>
    with WidgetsBindingObserver {
  ModoVista _modoVista = ModoVista.letraAcordes;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WakeLockService.enable();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      WakeLockService.disable();
    } else if (state == AppLifecycleState.resumed) {
      WakeLockService.enable();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    WakeLockService.disable();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final asyncSong = ref.watch(cancionDetailProvider(widget.cancionId));

    return Scaffold(
      appBar: AppBar(
        title: Text(asyncSong.value?.titulo ?? 'Canción'),
        actions: [
          if (widget.onEditSong != null)
            IconButton(
              tooltip: 'Editar canción',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => widget.onEditSong!(widget.cancionId),
            ),
        ],
      ),
      body: asyncSong.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error al cargar canción: $err')),
        data: (cancion) {
          if (cancion == null) {
            return const Center(child: Text('La canción fue eliminada.'));
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ModoVistaPill(
                    currentMode: _modoVista,
                    availableModes: const [
                      ModoVista.letraAcordes,
                      ModoVista.soloLetra,
                      ModoVista.soloAcordes,
                    ],
                    onChanged: (m) => setState(() => _modoVista = m),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: SongContentView(
                      cancion: cancion,
                      modoVista: _modoVista,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
