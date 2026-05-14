import 'package:flutter/material.dart';

class AccessibilityUtils {
  // SnackBar accesible
  static void showAccessibleSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,

        content: Semantics(
          liveRegion: true,
          child: Text(message, style: const TextStyle(fontSize: 16)),
        ),

        duration: const Duration(seconds: 3),

        action: SnackBarAction(
          label: 'OK',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  // CORREGIDO:
  // Uso de computeLuminance() nativo de Flutter
  static bool hasSufficientContrast(Color background, Color foreground) {
    final backgroundLum = background.computeLuminance() + 0.05;

    final foregroundLum = foreground.computeLuminance() + 0.05;

    final contrastRatio =
        backgroundLum > foregroundLum
            ? backgroundLum / foregroundLum
            : foregroundLum / backgroundLum;

    return contrastRatio >= 4.5;
  }

  // Detectar tema oscuro
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  // Colores adaptativos
  static Color adaptiveCardColor(BuildContext context) {
    return isDarkMode(context) ? Colors.grey.shade900 : Colors.grey.shade100;
  }

  // Color accesible para focus
  static const Color focusColor = Color(0xFFFF6B00);

  // Generar descripciones semánticas
  static String generateImageDescription(String imageName) {
    final descriptions = {
      'profile': 'Foto de perfil del usuario',

      'logo': 'Logo de la aplicación',

      'settings': 'Icono de configuración',

      'home': 'Icono de inicio',
    };

    return descriptions[imageName] ?? 'Imagen $imageName';
  }
}
