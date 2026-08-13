import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Paleta y estilos inspirados en la identidad visual de F1:
/// negro carbono, rojo carrera y acentos metálicos.
class AppColors {
  static const Color background = Color(0xFF0A0A0C);
  static const Color surface = Color(0xFF17171C);
  static const Color surfaceLight = Color(0xFF212127);
  static const Color racingRed = Color(0xFFE10600);
  static const Color racingRedDark = Color(0xFFB00500);
  static const Color accentGold = Color(0xFFC9A44C);
  static const Color textPrimary = Color(0xFFF5F5F7);
  static const Color textSecondary = Color(0xFFA0A0A8);
  static const Color success = Color(0xFF00D26A);

  // Colores por escudería (aprox. temporada actual, se pueden ajustar)
  static const Map<String, Color> teamColors = {
    'red_bull': Color(0xFF3671C6),
    'ferrari': Color(0xFFE8002D),
    'mercedes': Color(0xFF27F4D2),
    'mclaren': Color(0xFFFF8000),
    'aston_martin': Color(0xFF229971),
    'alpine': Color(0xFFFF87BC),
    'williams': Color(0xFF64C4FF),
    'rb': Color(0xFF6692FF),
    'sauber': Color(0xFF52E252),
    'haas': Color(0xFFB6BABD),
  };

  static Color teamColor(String constructorId) {
    return teamColors[constructorId] ?? racingRed;
  }
}

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.racingRed,
        secondary: AppColors.accentGold,
        surface: AppColors.surface,
        error: AppColors.racingRed,
      ),
      textTheme: GoogleFonts.titilliumWebTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.titilliumWeb(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
          letterSpacing: 0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: EdgeInsets.zero,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.racingRed,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        hintStyle: const TextStyle(color: AppColors.textSecondary),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.surfaceLight, thickness: 1),
    );
  }
}

/// Widget reutilizable: franja diagonal estilo "start-finish line" para
/// dar dinamismo a headers y separadores.
class RacingStripe extends StatelessWidget {
  final double height;
  const RacingStripe({super.key, this.height = 4});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.racingRed, AppColors.accentGold],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );
  }
}
