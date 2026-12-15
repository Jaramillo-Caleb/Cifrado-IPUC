<div align="center">

# Cifrado-IPUC

**Gestor de repertorio cifrado y ejecución en vivo para músicos — 100 % offline en Android.**

Redacta letras, ancla acordes americanos táctilmente sobre cada palabra y dirige tus cultos con tarjetas deslizables sin depender de internet, cuentas ni servidores.

![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?style=flat-square&logo=android&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?style=flat-square&logo=flutter&logoColor=white)
![Storage](https://img.shields.io/badge/Local--First-SQLite%20%2F%20Drift-003B57?style=flat-square&logo=sqlite&logoColor=white)
![Network](https://img.shields.io/badge/Conectividad-100%25%20Offline-141414?style=flat-square)

</div>

---

## ¿Por qué Cifrado-IPUC?

En tarima, campamentos o templos con baja conectividad, depender de portales web genera pausas y publicidad; y alinear acordes con espacios en archivos de texto o PDF termina descuadrándose según el tamaño de pantalla.

**Cifrado-IPUC** combina el rigor del anclaje estructural palabra–acorde (hasta 2 ranuras por palabra sin dividir sílabas) con un teclado táctil musical embebido y listas de culto en vivo con respuesta inmediata.

---

## Características principales

- **Editor Dual inteligente:** Conmuta explícitamente entre **Modo Letra** (teclado del sistema Android para redactar o pegar letras por secciones) y **Modo Acordes** (bloquea ediciones accidentales y abre el teclado musical americano).
- **Anclaje por Ranuras (1 y 2):** Asigna acordes sobre la marcha en **Ranura 1** (inicio de palabra) y habilita **Ranura 2** (final de palabra) manteniendo la alineación intacta desde pantallas de `320 dp`.
- **Teclado Americano EBNF:** Composición táctil validada formalmente (`Raíz + Alteración + Cualidad + /Bajo`) más secciones puramente instrumentales (`[Intro]`, `[Instrumental]`, `[Final]`).
- **Servicios en Tarjetas (Live):** Agrupa canciones en orden para cada culto (admitiendo canciones repetidas), navega por *swipe* horizontal con **WakeLock** automático y alterna entre 4 modos no destructivos:
  - `Letra + acordes`
  - `Solo letra`
  - `Solo acordes`
  - `Solo títulos` *(índice táctil directo sin mostrar tonalidad)*
- **Fuente Única de Verdad:** Los Servicios referencian tus Canciones Base; editar una canción actualiza automáticamente todos los Servicios asociados, y eliminarla avisa previamente qué Servicios están vinculados.

---

## Capturas de pantalla

| Servicios | Editor Dual (Modo Acordes) | Tarjetas en Vivo |
| :---: | :---: | :---: |
| ![Servicios](docs/screenshots/servicios.png) | ![Editor](docs/screenshots/editor.png) | ![Tarjetas](docs/screenshots/tarjetas.png) |

---

## Arquitectura y Stack

Diseñado bajo arquitectura **MVVM Feature-First** con enfoque estrictamente **Local-First** (sin backend ni permiso `INTERNET` en producción):

| Capa | Tecnología / Patrón | Responsabilidad |
| :--- | :--- | :--- |
| **Presentación & Estado** | Flutter + `flutter_riverpod` | UI reactiva separada de la lógica de vista (`services`, `songs`, `editor`). |
| **Dominio puro** | Dart puro | Entidades inmutables y parser estricto de acordes **EBNF (ISO/IEC 14977)**. |
| **Persistencia** | `drift` + `drift_flutter` (SQLite) | Base de datos relacional local con `PRAGMA foreign_keys = ON` y streams `.watch()`. |
| **Hardware OS** | `wakelock_plus` | Mantiene la pantalla encendida en vivo con liberación automática en segundo plano. |

---

## Inicio rápido

### Prerrequisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) configurado para Android.
- Dispositivo Android físico (con depuración USB) o emulador.

### Instalación y ejecución

```bash
# 1. Clonar el repositorio
git clone https://github.com/TU_USUARIO/cifrado_ipuc.git
cd cifrado_ipuc

# 2. Instalar dependencias
flutter pub get

# 3. Ejecutar pruebas (Dominio, SQLite en memoria y Widgets)
flutter test

# 4. Instalar en dispositivo conectado en modo release
flutter run --release
```

### Generar APK instalable para Android

```bash
flutter build apk --release
```
El instalador quedará generado en `build/app/outputs/flutter-apk/app-release.apk`.

*(Si modificas tablas o DAOs de Drift, regenera el código con `dart run build_runner build --delete-conflicting-outputs`.)*

---

## Estructura del proyecto

```text
cifrado_ipuc/
├── android/                   # Configuración nativa Android (sin permiso INTERNET)
├── lib/
│   ├── app.dart               # Shell principal de navegación (inicio en Servicios)
│   ├── main.dart              # Punto de entrada con ProviderScope
│   ├── core/
│   │   ├── data/              # Tablas Drift, AppDatabase, DAOs reactivos y Repositorios
│   │   ├── domain/            # Entidades inmutables, enums y Value Object AcordeEbnf
│   │   ├── services/          # WakeLockService
│   │   ├── theme/             # Tokens visuales y AppTheme
│   │   └── widgets/           # WordChordTile, SongContentView, ModoVistaPill
│   └── features/
│       ├── editor/            # EditorDualPage, TecladoAcordesWidget, EditorViewModel
│       ├── services/          # ServiciosPage, ServicioEditorPage, TarjetasLivePage
│       └── songs/             # BibliotecaPage, CancionLecturaPage, SongsViewModel
├── test/                      # Pruebas unitarias de dominio, SQLite y widgets
└── pubspec.yaml
```

---

## Autor

**Caleb Josué Jaramillo Rendón** — Colombia (2026)