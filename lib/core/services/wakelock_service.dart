import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Encapsula wakelock_plus para evitar fallos en pruebas donde el canal
/// nativo (Pigeon / MethodChannel) no está registrado, preservando RF-12 y
/// RNF-07 en Android real.
abstract final class WakeLockService {
  static Future<void> enable() async {
    try {
      await WakelockPlus.enable();
    } on MissingPluginException {
      // Ignorado en entorno de pruebas sin host nativo
    } on PlatformException {
      // Ignorado en entorno de pruebas (Pigeon channel-error)
    }
  }

  static Future<void> disable() async {
    try {
      await WakelockPlus.disable();
    } on MissingPluginException {
      // Ignorado en entorno de pruebas sin host nativo
    } on PlatformException {
      // Ignorado en entorno de pruebas (Pigeon channel-error)
    }
  }
}
