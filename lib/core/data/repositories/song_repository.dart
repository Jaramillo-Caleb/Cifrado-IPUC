import '../../domain/domain.dart';
import '../daos/song_dao.dart';

class SongRepository {
  SongRepository(this._dao);

  final SongDao _dao;

  Stream<List<Cancion>> watchCanciones() => _dao.watchAllSongs();

  Stream<Cancion?> watchCancion(String id) => _dao.watchSongById(id);

  Future<Cancion?> getCancion(String id) => _dao.getSongById(id);

  Future<void> guardarCancion(Cancion cancion) => _dao.guardarCancion(cancion);

  Future<void> upsertRanuraAcorde({
    required String ranuraId,
    required String palabraId,
    required int posicion,
    required AcordeEbnf acorde,
    required String cancionId,
    required int updatedAt,
  }) => _dao.upsertRanuraAcorde(
    ranuraId: ranuraId,
    palabraId: palabraId,
    posicion: posicion,
    acorde: acorde,
    cancionId: cancionId,
    updatedAt: updatedAt,
  );

  Future<void> deleteRanuraAcorde({
    required String palabraId,
    required int posicion,
    required String cancionId,
    required int updatedAt,
  }) => _dao.deleteRanuraAcorde(
    palabraId: palabraId,
    posicion: posicion,
    cancionId: cancionId,
    updatedAt: updatedAt,
  );

  Future<void> replaceAcordesInstrumentales({
    required String lineaId,
    required List<AcordeInstrumental> acordes,
    required String cancionId,
    required int updatedAt,
  }) => _dao.replaceAcordesInstrumentales(
    lineaId: lineaId,
    acordes: acordes,
    cancionId: cancionId,
    updatedAt: updatedAt,
  );

  Future<List<String>> obtenerNombresServiciosAfectados(String cancionId) =>
      _dao.obtenerNombresServiciosAfectados(cancionId);

  Future<int> contarServicios(String cancionId) async =>
      (await _dao.obtenerNombresServiciosAfectados(cancionId)).length;

  Future<void> deleteCascade(String cancionId) => _dao.deleteCascade(cancionId);
}
