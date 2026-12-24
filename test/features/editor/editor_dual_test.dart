import 'package:cifrado_ipuc/core/data/database/app_database.dart';
import 'package:cifrado_ipuc/core/data/repositories/data_providers.dart';
import 'package:cifrado_ipuc/core/theme/app_theme.dart';
import 'package:cifrado_ipuc/features/editor/presentation/editor_dual_page.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpEditorWithNavHost(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
      child: MaterialApp(
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const EditorDualPage(),
                    ),
                  );
                },
                child: const Text('Abrir editor'),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  await tester.tap(find.text('Abrir editor'));
  await tester.pumpAndSettle();
}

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

  testWidgets('DEF-002: sin cambios sale directo sin diálogo', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await _pumpEditorWithNavHost(tester, db);
    expect(find.text('Nueva canción'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('Cambios sin guardar'), findsNothing);
    expect(find.text('Abrir editor'), findsOneWidget);
  });

  testWidgets(
    'DEF-002: con cambios pide confirmación y permite Seguir editando / Descartar',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await _pumpEditorWithNavHost(tester, db);

      await tester.enterText(
        find.widgetWithText(TextField, 'Título de la canción'),
        'Salmo 23',
      );
      await tester.pump();

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('Cambios sin guardar'), findsOneWidget);

      await tester.tap(find.text('Seguir editando'));
      await tester.pumpAndSettle();
      expect(find.text('Nueva canción'), findsOneWidget);
      expect(find.text('Salmo 23'), findsOneWidget);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Descartar'));
      await tester.pumpAndSettle();

      expect(find.text('Abrir editor'), findsOneWidget);
      expect(await db.songDao.getAllSongsSummary(), isEmpty);
    },
  );

  testWidgets(
    'DEF-002: Guardar desde el diálogo valida y persiste antes de salir',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await _pumpEditorWithNavHost(tester, db);

      // Caso inválido: letra sin título -> muestra error RF-01 y no sale
      await tester.enterText(
        find.widgetWithText(
          TextField,
          'Escribe o pega la letra de esta sección...',
        ),
        'Aleluya',
      );
      await tester.pump();

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      expect(find.text('Nueva canción'), findsOneWidget);
      expect(
        find.text('Ingresa un título obligatorio para la canción.'),
        findsOneWidget,
      );
      expect(await db.songDao.getAllSongsSummary(), isEmpty);

      // Caso válido: agregamos título y guardamos desde el diálogo
      await tester.enterText(
        find.widgetWithText(TextField, 'Título de la canción'),
        'Aleluya',
      );
      await tester.pump();

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      final songs = await db.songDao.getAllSongsSummary();
      expect(songs.length, 1);
      expect(songs.first.titulo, 'Aleluya');
      expect(find.text('Abrir editor'), findsOneWidget);
    },
  );

  testWidgets(
    'DEF-003 / RNF-04: objetivos táctiles >= 48x48 dp en Modo Acordes y Teclado',
    (tester) async {
      final semanticsHandle = tester.ensureSemantics();

      try {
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

        // Agregamos palabras cortas ("a", "es") y una sección Instrumental
        await tester.enterText(
          find.widgetWithText(TextField, 'Título de la canción'),
          'Prueba Accesibilidad',
        );
        await tester.enterText(
          find.widgetWithText(
            TextField,
            'Escribe o pega la letra de esta sección...',
          ),
          'a es',
        );
        await tester.tap(find.text('Sección'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('[Instrumental]'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Agregar sección'));
        await tester.pumpAndSettle();

        // Pasamos a Modo Acordes y agregamos acorde instrumental Esus2
        await tester.tap(find.text('Modo Acordes'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Toca aquí para insertar acordes...'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('E'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('sus2'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Listo'));
        await tester.pumpAndSettle();

        // Verificamos tamaño >= 48x48 dp en palabras cortas y chip instrumental
        for (final label in const ['a', 'es', 'Esus2']) {
          final inkWell = find
              .ancestor(of: find.text(label), matching: find.byType(InkWell))
              .first;
          final size = tester.getSize(inkWell);
          expect(
            size.width,
            greaterThanOrEqualTo(48),
            reason: '"$label" debe tener ancho táctil >= 48 dp',
          );
          expect(
            size.height,
            greaterThanOrEqualTo(48),
            reason: '"$label" debe tener alto táctil >= 48 dp',
          );
        }

        // Abrimos teclado sobre palabra corta y verificamos Ranura 1 y Ranura 2
        await tester.tap(find.text('a'));
        await tester.pumpAndSettle();

        for (final slotLabel in const ['Ranura 1', 'Ranura 2']) {
          final slotInkWell = find
              .ancestor(
                of: find.text(slotLabel),
                matching: find.byType(InkWell),
              )
              .first;
          final size = tester.getSize(slotInkWell);
          expect(size.width, greaterThanOrEqualTo(48));
          expect(size.height, greaterThanOrEqualTo(48));
        }

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      } finally {
        semanticsHandle.dispose();
      }
    },
  );

  testWidgets(
    'OBS-04 / RF-01: bloquea guardar con título vacío y muestra error',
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

      await tester.enterText(
        find.widgetWithText(
          TextField,
          'Escribe o pega la letra de esta sección...',
        ),
        'Santo eres Señor',
      );

      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      expect(
        find.text('Ingresa un título obligatorio para la canción.'),
        findsOneWidget,
      );
      expect(await db.songDao.getAllSongsSummary(), isEmpty);
    },
  );

  testWidgets(
    'OBS-04 / RF-06: crea línea [Instrumental] con secuencia de acordes en UI',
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

      await tester.enterText(
        find.widgetWithText(TextField, 'Título de la canción'),
        'Adoración Instrumental',
      );

      // Abrir diálogo de nueva sección y elegir [Instrumental]
      await tester.tap(find.text('Sección'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('[Instrumental]'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Agregar sección'));
      await tester.pumpAndSettle();

      // Tocar la caja instrumental en Modo Letra para ir directo al teclado
      await tester.tap(
        find.text('Toca para agregar acordes instrumentales...'),
      );
      await tester.pumpAndSettle();
      expect(find.text('[Instrumental] Instr.'), findsNWidgets(2));

      // Insertar G y luego + Acorde -> D
      await tester.tap(find.text('G'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('+ Acorde'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('D'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      final songs = await db.songDao.getAllSongsSummary();
      expect(songs.length, 1);
      final loaded = await db.songDao.getSongById(songs.first.id);
      final instrLine = loaded!.lineas.singleWhere((l) => l.esInstrumental());
      expect(instrLine.etiquetaSeccion, 'Instrumental');
      expect(instrLine.acordesInstr.map((a) => a.acorde.formatear()).toList(), [
        'G',
        'D',
      ]);
    },
  );
}
