import 'package:cifrado_ipuc/core/domain/domain.dart';
import 'package:cifrado_ipuc/core/theme/app_theme.dart';
import 'package:cifrado_ipuc/core/widgets/song_content_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_screenshot/golden_screenshot.dart';
import 'package:uuid/uuid.dart';

const _redmiNote11Pro = ScreenshotDevice(
  platform: TargetPlatform.android,
  resolution: Size(1080, 2340),
  pixelRatio: 2.75,
  goldenSubFolder: 'goldens/',
  frameBuilder: ScreenshotFrame.androidPhone,
);

Cancion _buildDef001Song(Uuid uuid) {
  final now = DateTime.now().millisecondsSinceEpoch;
  final songId = uuid.v4();
  final l1 = uuid.v4();
  final l2 = uuid.v4();

  final pDicen = uuid.v4();
  final pQue2 = uuid.v4();
  final pRealidad = uuid.v4();

  return Cancion(
    id: songId,
    titulo: 'Prueba DEF-001',
    tonalidadRef: 'D',
    createdAt: now,
    updatedAt: now,
    lineas: [
      LineaEtiquetada(
        id: l1,
        cancionId: songId,
        orden: 0,
        etiquetaSeccion: 'Estrofa',
        tipo: TipoLinea.texto,
        palabras: [
          Palabra(
            id: pDicen,
            lineaId: l1,
            orden: 0,
            texto: 'Dicen',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pDicen,
              posicion: 1,
              acorde: AcordeEbnf.parse('D'),
            ),
          ),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 1, texto: 'que'),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 2, texto: 'no'),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 3, texto: 'existes'),
          Palabra(
            id: pQue2,
            lineaId: l1,
            orden: 4,
            texto: 'que',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pQue2,
              posicion: 1,
              acorde: AcordeEbnf.parse('G'),
            ),
          ),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 5, texto: 'no'),
          Palabra(id: uuid.v4(), lineaId: l1, orden: 6, texto: 'eres'),
        ],
      ),
      LineaEtiquetada(
        id: l2,
        cancionId: songId,
        orden: 1,
        etiquetaSeccion: 'Estrofa',
        tipo: TipoLinea.texto,
        palabras: [
          Palabra(
            id: pRealidad,
            lineaId: l2,
            orden: 0,
            texto: 'realidad',
            ranura1: RanuraAcorde(
              id: uuid.v4(),
              palabraId: pRealidad,
              posicion: 1,
              acorde: AcordeEbnf.parse('Esus4'),
            ),
          ),
        ],
      ),
    ],
  );
}

void main() {
  const uuid = Uuid();

  testWidgets(
    'DEF-001: ninguna palabra se fragmenta con DPR 2.75 y escala 1.3x',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final song = _buildDef001Song(uuid);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.3)),
            child: child!,
          ),
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Referencia',
                    key: Key('single_line_ref'),
                    softWrap: false,
                    maxLines: 1,
                    style: TextStyle(fontSize: 16, height: 1.35),
                  ),
                  SongContentView(
                    cancion: song,
                    modoVista: ModoVista.letraAcordes,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final singleLineHeight = tester
          .getSize(find.byKey(const Key('single_line_ref')))
          .height;

      for (final word in const ['Dicen', 'existes', 'eres', 'realidad']) {
        final wordHeight = tester.getSize(find.text(word)).height;
        expect(
          wordHeight,
          lessThanOrEqualTo(singleLineHeight + 1.0),
          reason: 'La palabra "$word" se partió en más de un renglón',
        );
      }

      for (final repeatedWord in const ['que', 'no']) {
        final matches = find.text(repeatedWord);
        expect(matches, findsNWidgets(2));
        for (var i = 0; i < 2; i++) {
          expect(
            tester.getSize(matches.at(i)).height,
            lessThanOrEqualTo(singleLineHeight + 1.0),
            reason: 'La palabra "$repeatedWord" (#$i) se partió de renglón',
          );
        }
      }

      expect(tester.takeException(), isNull);
    },
  );

  testGoldens('DEF-001: golden con escala de fuente 1.3x', (tester) async {
    final song = _buildDef001Song(uuid);

    await tester.pumpWidget(
      ScreenshotApp(
        device: _redmiNote11Pro,
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.3)),
            child: Theme(
              data: AppTheme.light(),
              child: Scaffold(
                appBar: AppBar(title: const Text('Prueba DEF-001')),
                body: Padding(
                  padding: const EdgeInsets.all(16),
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
                        modoVista: ModoVista.letraAcordes,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.loadAssets();
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/def_001_escala_fuente.png'),
    );
  });
}
