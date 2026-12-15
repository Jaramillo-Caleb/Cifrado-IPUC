import 'package:cifrado_ipuc/core/data/database/app_database.dart';
import 'package:cifrado_ipuc/core/data/repositories/data_providers.dart';
import 'package:cifrado_ipuc/core/theme/app_theme.dart';
import 'package:cifrado_ipuc/features/editor/presentation/editor_dual_page.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'CIPUC-SEC-01 / HU-05 / HU-07 / HU-08: crea canción y ancla Ranura 1 y 2',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const EditorDualPage(),
          ),
        ),
      );

      // 1. Modo Letra: ingresar título y letra
      await tester.enterText(
        find.widgetWithText(TextField, 'Título de la canción'),
        'Cuán Grande es Él',
      );
      await tester.enterText(
        find.widgetWithText(
          TextField,
          'Escribe o pega la letra de esta sección...',
        ),
        'Cuán grande es Él',
      );

      // 2. Conmutar a Modo Acordes
      await tester.tap(find.text('Modo Acordes'));
      await tester.pumpAndSettle();

      // 3. Tocar palabra "grande" -> abre teclado con Ranura 1 por defecto
      await tester.tap(find.text('grande'));
      await tester.pumpAndSettle();
      expect(find.text('«grande»'), findsOneWidget);

      // 4. Seleccionar acorde G en Ranura 1
      await tester.tap(find.text('G'));
      await tester.pumpAndSettle();

      // 5. Habilitar 2.ª Ranura y seleccionar D/F#
      await tester.tap(find.text('+ 2.ª Ranura'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('D'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('/ Bajo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('F'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('#'));
      await tester.pumpAndSettle();

      // 6. Cerrar teclado y guardar
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      // Verificar persistencia en SQLite
      final songs = await db.songDao.getAllSongsSummary();
      expect(songs.length, 1);
      final loaded = await db.songDao.getSongById(songs.first.id);
      final palabraGrande = loaded!.lineas.first.palabras[1];
      expect(palabraGrande.texto, 'grande');
      expect(palabraGrande.ranura1?.acorde.formatear(), 'G');
      expect(palabraGrande.ranura2?.acorde.formatear(), 'D/F#');
    },
  );
}
