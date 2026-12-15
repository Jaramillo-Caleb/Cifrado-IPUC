import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/editor/presentation/editor_dual_page.dart';
import 'features/services/presentation/servicios_page.dart';
import 'features/songs/presentation/biblioteca_page.dart';

class CifradoIpucApp extends StatelessWidget {
  const CifradoIpucApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cifrado-IPUC',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const _MainShell(),
    );
  }
}

class _MainShell extends StatefulWidget {
  const _MainShell();

  @override
  State<_MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<_MainShell> {
  // Pestaña inicial por defecto: Servicios (RF-09 / HU-09)
  int _selectedIndex = 0;

  void _openEditor(BuildContext context, {String? cancionId}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EditorDualPage(cancionId: cancionId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const ServiciosPage(),
      BibliotecaPage(
        onCreateSong: () => _openEditor(context),
        onEditSong: (id) => _openEditor(context, cancionId: id),
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.layers_outlined),
              selectedIcon: Icon(Icons.layers),
              label: 'Servicios',
            ),
            NavigationDestination(
              icon: Icon(Icons.music_note_outlined),
              selectedIcon: Icon(Icons.music_note),
              label: 'Canciones',
            ),
          ],
        ),
      ),
    );
  }
}
