import 'package:flutter/foundation.dart' show kIsWeb;

String getBaseUrl() {
  if (kIsWeb) {
    return 'http://localhost:8080/api/v1';
  }
  // Para evitar importar dart:io en web, haz checks por string
  // y usa un try/catch opcional si quieres.
  // O crea dos archivos con conditional imports, pero te dejo la simple.

  // ANDROID EMULATOR (AVD)
  // "localhost" del emulador => host PC es 10.0.2.2
  // Si pruebas en emulador:
  return 'http://10.0.2.2:8080/api/v1';

  // Si vas a compilar para otras plataformas, puedes ajustar así:
  // - iOS Simulator: 'http://127.0.0.1:8080/api/v1'
  // - Dispositivo físico (Android/iOS): 'http://<TU-IP-LAN-PC>:8080/api/v1'
  // - Windows/Mac/Linux (app de escritorio en la misma máquina que el backend): 'http://localhost:8080/api/v1'
}