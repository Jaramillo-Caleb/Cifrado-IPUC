import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/domain.dart';
import '../../../core/services/wakelock_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/modo_vista_pill.dart';
import '../../../core/widgets/song_content_view.dart';
import '../viewmodel/services_viewmodel.dart';
import 'servicio_editor_page.dart';

class TarjetasLivePage extends ConsumerStatefulWidget {
  const TarjetasLivePage({super.key, required this.servicioId});

  final String servicioId;

  @override
  ConsumerState<TarjetasLivePage> createState() => _TarjetasLivePageState();
}

class _TarjetasLivePageState extends ConsumerState<TarjetasLivePage>
    with WidgetsBindingObserver {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  ModoVista _modoVista = ModoVista.letraAcordes;
  ModoVista _lastContentMode = ModoVista.letraAcordes;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // CIPUC-SEC-02 paso 5 / RF-12: pantalla siempre activa en Servicio
    WakeLockService.enable();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // RNF-07 / DoD-04: libera WakeLock al pasar a segundo plano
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
    // CIPUC-SEC-02 paso 11
    WakeLockService.disable();
    _pageController.dispose();
    super.dispose();
  }

  void _onModeChanged(ModoVista newMode) {
    setState(() {
      if (newMode != ModoVista.soloTitulos) {
        _lastContentMode = newMode;
      }
      _modoVista = newMode;
    });
  }

  void _jumpToCard(int index) {
    setState(() {
      _currentIndex = index;
      _modoVista = _lastContentMode;
    });
    if (_pageController.hasClients) {
      _pageController.jumpToPage(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final asyncSrv = ref.watch(servicioConCancionesProvider(widget.servicioId));

    return Scaffold(
      appBar: AppBar(
        title: Text(asyncSrv.value?.nombre ?? 'Servicio'),
        // RN-05: sin botones de edición accidentales durante la ejecución en tarima
      ),
      body: asyncSrv.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('Error al cargar servicio: $err')),
        data: (servicio) {
          if (servicio == null) {
            return const Center(child: Text('Servicio no encontrado.'));
          }

          final items = [
            for (final item in servicio.items)
              if (item.cancion != null) item,
          ];

          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Este servicio no tiene canciones.',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primaryDark,
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                ServicioEditorPage(servicioId: servicio.id),
                          ),
                        );
                      },
                      child: const Text('Agregar canciones'),
                    ),
                  ],
                ),
              ),
            );
          }

          final safeIndex = _currentIndex.clamp(0, items.length - 1);
          if (safeIndex != _currentIndex) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              setState(() => _currentIndex = safeIndex);
              if (_pageController.hasClients) {
                _pageController.jumpToPage(safeIndex);
              }
            });
          }

          return Column(
            children: [
              // Barra de Modo de Visualización + Contador 2 / 5
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: Row(
                  children: [
                    ModoVistaPill(
                      currentMode: _modoVista,
                      availableModes: ModoVista.values,
                      onChanged: _onModeChanged,
                    ),
                    const Spacer(),
                    if (_modoVista != ModoVista.soloTitulos)
                      Text(
                        '${safeIndex + 1} / ${items.length}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),

              // IndexedStack conserva vivo el PageView para transiciones < 100 ms
              Expanded(
                child: IndexedStack(
                  index: _modoVista == ModoVista.soloTitulos ? 1 : 0,
                  children: [
                    _buildTarjetasPageView(items, safeIndex),
                    _buildSoloTitulosList(items, safeIndex),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTarjetasPageView(List<ServicioItem> items, int activeIdx) {
    final effectiveMode = _modoVista == ModoVista.soloTitulos
        ? _lastContentMode
        : _modoVista;

    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: items.length,
            onPageChanged: (idx) => setState(() => _currentIndex = idx),
            itemBuilder: (context, index) {
              final song = items[index].cancion!;
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: SongContentView(
                      cancion: song,
                      modoVista: effectiveMode,
                      showTitle: effectiveMode != ModoVista.soloAcordes,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        // Indicador de puntos inferior
        Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            6,
            16,
            12 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            alignment: WrapAlignment.center,
            children: [
              for (var i = 0; i < items.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: i == activeIdx ? 10 : 7,
                  height: i == activeIdx ? 10 : 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == activeIdx
                        ? AppColors.primaryDark
                        : AppColors.border,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  /// RF-13 d / UI-04 / HU-12: listado directo sin tonalidad; tocar salta a la tarjeta.
  Widget _buildSoloTitulosList(List<ServicioItem> items, int activeIdx) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        16,
        4,
        16,
        24 + MediaQuery.paddingOf(context).bottom,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final song = items[index].cancion!;
        final isActive = index == activeIdx;

        return Material(
          color: isActive ? AppColors.primaryDark : AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: isActive ? AppColors.primaryDark : AppColors.border,
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _jumpToCard(index),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                child: Text(
                  '${index + 1}. ${song.titulo}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isActive ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
