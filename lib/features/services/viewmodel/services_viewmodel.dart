import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/data/repositories/data_providers.dart';
import '../../../core/data/repositories/service_repository.dart';
import '../../../core/domain/domain.dart';

/// Stream reactivo del listado de Servicios (RF-09).
final serviciosStreamProvider = StreamProvider<List<Servicio>>((ref) {
  final repo = ref.watch(serviceRepositoryProvider);
  return repo.watchServicios();
});

/// Stream reactivo de un Servicio con todas sus Canciones Base hidratadas (CIPUC-SEC-02).
final servicioConCancionesProvider = StreamProvider.family<Servicio?, String>((
  ref,
  servicioId,
) {
  final repo = ref.watch(serviceRepositoryProvider);
  return repo.watchServicioConCanciones(servicioId);
});

final servicesViewModelProvider = Provider<ServicesViewModel>((ref) {
  return ServicesViewModel(ref.watch(serviceRepositoryProvider));
});

/// ViewModel del módulo Servicios y Tarjetas en Vivo (CIPUC-DCL-001).
class ServicesViewModel {
  ServicesViewModel(this._repository);

  final ServiceRepository _repository;
  static const _uuid = Uuid();

  Future<Servicio> crearServicio(String nombre) async {
    final clean = nombre.trim();
    if (clean.isEmpty) {
      throw ArgumentError('El nombre del servicio es obligatorio.');
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    final servicio = Servicio(
      id: _uuid.v4(),
      nombre: clean,
      createdAt: now,
      updatedAt: now,
    );
    await _repository.guardarServicio(servicio);
    return servicio;
  }

  Future<void> renombrarServicio(Servicio servicio, String nuevoNombre) async {
    final clean = nuevoNombre.trim();
    if (clean.isEmpty) return;
    final hydrated =
        await _repository.getServicioConCanciones(servicio.id) ?? servicio;
    final updated = hydrated.copyWith(
      nombre: clean,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    );
    await _repository.guardarServicio(updated);
  }

  Future<void> guardarServicio(Servicio servicio) {
    return _repository.guardarServicio(
      servicio.copyWith(updatedAt: DateTime.now().millisecondsSinceEpoch),
    );
  }

  Future<void> eliminarServicio(String servicioId) {
    return _repository.deleteServicio(servicioId);
  }

  Servicio crearItemCancion(Servicio servicio, Cancion cancion) {
    return servicio.agregarCancion(itemId: _uuid.v4(), cancion: cancion);
  }
}
