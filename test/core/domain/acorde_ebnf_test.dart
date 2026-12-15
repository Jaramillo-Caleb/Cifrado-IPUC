import 'package:cifrado_ipuc/core/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AcordeEbnf (Gramática CIPUC-GLO-001 Sec. 4.1)', () {
    test(
      'parsea acordes simples, alterados, con cualidad y bajo invertido',
      () {
        final g = AcordeEbnf.parse('G');
        expect(g.raiz, 'G');
        expect(g.cualidad, '');
        expect(g.bajo, isNull);
        expect(g.formatear(), 'G');

        final dSlashFSharp = AcordeEbnf.parse('D/F#');
        expect(dSlashFSharp.raiz, 'D');
        expect(dSlashFSharp.cualidad, '');
        expect(dSlashFSharp.bajo, 'F#');
        expect(dSlashFSharp.formatear(), 'D/F#');

        final em7 = AcordeEbnf.parse('Em7');
        expect(em7.raiz, 'E');
        expect(em7.cualidad, 'm7');
        expect(em7.bajo, isNull);

        final complex = AcordeEbnf.parse('Bbmaj7/F');
        expect(complex.raiz, 'Bb');
        expect(complex.notaBase, 'B');
        expect(complex.alteracion, 'b');
        expect(complex.cualidad, 'maj7');
        expect(complex.bajo, 'F');
        expect(complex.formatear(), 'Bbmaj7/F');
      },
    );

    test('acepta todas las cualidades definidas en la gramática EBNF', () {
      for (final qual in AcordeEbnf.cualidadesValidas) {
        final chord = AcordeEbnf.parse('C$qual');
        expect(chord.cualidad, qual);
      }
    });

    test('rechaza acordes fuera de la gramática EBNF', () {
      const invalidos = [
        '',
        'g', // minúscula en raíz
        'H', // fuera de A-G
        'Cmaj9', // cualidad no especificada en EBNF
        'D/m', // bajo inválido
        'C/F##', // doble alteración
        'G ', // espacios
        'Am7/G#m', // bajo con cualidad
      ];

      for (final raw in invalidos) {
        expect(() => AcordeEbnf.parse(raw), throwsFormatException, reason: raw);
        expect(AcordeEbnf.tryParse(raw), isNull, reason: raw);
      }
    });

    test('construye correctamente desde partes (teclado de acordes)', () {
      final chord = AcordeEbnf.fromParts(
        notaBase: 'F',
        alteracion: '#',
        cualidad: 'm7',
        bajo: 'C#',
      );
      expect(chord.formatear(), 'F#m7/C#');
    });
  });
}
