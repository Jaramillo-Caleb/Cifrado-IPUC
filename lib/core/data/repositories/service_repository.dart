import '../../domain/domain.dart';
import '../daos/service_dao.dart';

class ServiceRepository {
  ServiceRepository(this._dao);

  final ServiceDao _dao;

  Stream<List<Servicio>> watchServicios() => _dao.watchAllServices();

  Stream<Servicio?> watchServicioConCanciones(String servicioId) =>
      _dao.watchServicioConCanciones(servicioId);

  Future<Servicio?> getServicioConCanciones(String servicioId) =>
      _dao.getServicioConCanciones(servicioId);

  Future<void> guardarServicio(Servicio servicio) =>
      _dao.guardarServicio(servicio);

  Future<void> reordenar(Servicio servicio, int oldIdx, int newIdx) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final actualizado = servicio
        .reordenar(oldIdx, newIdx)
        .copyWith(updatedAt: now);
    return _dao.guardarServicio(actualizado);
  }

  Future<void> deleteServicio(String servicioId) =>
      _dao.deleteServicio(servicioId);
}
