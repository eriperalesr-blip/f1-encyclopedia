import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Nota: la API Jolpica no tiene endpoint de "biografía" enriquecida.
/// Este detalle usa los datos base (nombre, número, nacionalidad, fecha
/// de nacimiento) que ya vienen del listado. Se puede ampliar más adelante
/// combinando con resultados históricos del propio piloto (ver comentario
/// al final del archivo).
class DriverDetailScreen extends StatelessWidget {
  final String driverId;
  const DriverDetailScreen({super.key, required this.driverId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(driverId.toUpperCase())),
      body: Column(
        children: [
          const RacingStripe(),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Detalle ampliado de $driverId.\n\n'
                  'Aquí puedes mostrar resultados por temporada usando:\n'
                  'GET /ergast/f1/drivers/$driverId/results.json\n\n'
                  'de F1ApiService, listando cada carrera con posición y puntos.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// SIGUIENTE PASO SUGERIDO (para cuando quieras ampliar esta pantalla):
// Agrega a F1ApiService un método:
//
// Future<List<dynamic>> getDriverResults(String driverId, {String season = 'current'}) async {
//   final data = await _getJson('$_jolpicaBase/$season/drivers/$driverId/results.json');
//   return data['MRData']['RaceTable']['Races'];
// }
//
// y luego construye aquí un FutureBuilder + ListView como en las otras pantallas.
