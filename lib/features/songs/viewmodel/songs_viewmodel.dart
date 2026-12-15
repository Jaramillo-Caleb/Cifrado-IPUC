import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/repositories/data_providers.dart';
import '../../../core/data/repositories/song_repository.dart';
import '../../../core/domain/domain.dart';

/// Stream reactivo del listado de Canciones Base en Biblioteca (RF-02).
final cancionesStreamProvider = StreamProvider<List<Cancion>>((ref) {
  final repo = ref.watch(songRepositoryProvider);
  return repo.watchCanciones();
});

/// Stream reactivo de una Canción Base individual (RF-02, RF-03).
final cancionDetailProvider = StreamProvider.family<Cancion?, String>((
  ref,
  cancionId,
) {
  final repo = ref.watch(songRepositoryProvider);
  return repo.watchCancion(cancionId);
});

final songsViewModelProvider = Provider<SongsViewModel>((ref) {
  return SongsViewModel(ref.watch(songRepositoryProvider));
});

/// ViewModel del módulo Biblioteca de Canciones (CIPUC-DCL-001 / CIPUC-SEC-03).
class SongsViewModel {
  SongsViewModel(this._repository);

  final SongRepository _repository;

  /// Consulta los nombres de Servicios afectados antes de mostrar el diálogo
  /// de eliminación (CIPUC-SEC-03 pasos 2-5).
  Future<List<String>> obtenerServiciosAfectados(String cancionId) {
    return _repository.obtenerNombresServiciosAfectados(cancionId);
  }

  /// Ejecuta el borrado en cascada tras confirmación (CIPUC-SEC-03 pasos 10-12).
  Future<void> eliminarCancion(String cancionId) {
    return _repository.deleteCascade(cancionId);
  }
}
