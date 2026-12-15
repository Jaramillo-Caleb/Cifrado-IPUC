import 'package:cifrado_ipuc/core/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Entidades de Dominio Cifrado-IPUC', () {
    test(
      'Palabra admite máximo 2 ranuras (1=Inicio, 2=Final) y valida posiciones',
      () {
        final p = Palabra(
          id: 'p1',
          lineaId: 'l1',
          orden: 0,
          texto: 'grande',
          ranura1: RanuraAcorde(
            id: 'r1',
            palabraId: 'p1',
            posicion: 1,
            acorde: AcordeEbnf.parse('G'),
          ),
          ranura2: RanuraAcorde(
            id: 'r2',
            palabraId: 'p1',
            posicion: 2,
            acorde: AcordeEbnf.parse('D'),
          ),
        );

        expect(p.tieneDosRanuras(), isTrue);
        expect(p.texto, 'grande');

        expect(
          () => RanuraAcorde(
            id: 'r3',
            palabraId: 'p1',
            posicion: 3,
            acorde: AcordeEbnf.parse('C'),
          ),
          throwsArgumentError,
        );
      },
    );

    test(
      'Servicio permite repetir canciones y reordenar recalculando índices',
      () {
        final c1 = Cancion(
          id: 'c1',
          titulo: 'Alaba a Dios',
          createdAt: 1000,
          updatedAt: 1000,
        );
        final c2 = Cancion(
          id: 'c2',
          titulo: 'Cuán Grande es Él',
          createdAt: 1000,
          updatedAt: 1000,
        );

        var servicio = Servicio(
          id: 's1',
          nombre: 'Culto Dominical',
          createdAt: 1000,
          updatedAt: 1000,
        );

        servicio = servicio
            .agregarCancion(itemId: 'i1', cancion: c1)
            .agregarCancion(itemId: 'i2', cancion: c2)
            .agregarCancion(itemId: 'i3', cancion: c1); // repetida

        expect(servicio.items.length, 3);
        expect(servicio.items.map((e) => e.orden), [0, 1, 2]);

        final reordenado = servicio.reordenar(2, 0);
        expect(reordenado.items.map((e) => e.id), ['i3', 'i1', 'i2']);
        expect(reordenado.items.map((e) => e.orden), [0, 1, 2]);
      },
    );
  });
}
