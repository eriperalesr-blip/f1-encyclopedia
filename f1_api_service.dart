import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/driver.dart';
import '../models/constructor.dart';
import '../models/circuit.dart';
import '../models/race.dart';

/// Servicio central de datos de F1.
///
/// - Jolpica-F1 (https://api.jolpi.ca) es el sucesor gratuito y sin
///   autenticación de la extinta API Ergast. Cubre datos históricos:
///   pilotos, constructores, circuitos, resultados y clasificaciones
///   desde 1950 hasta hoy.
/// - OpenF1 (https://openf1.org) es gratuita y da datos de sesiones
///   recientes/en vivo (útil para "temporada actual" en detalle).
class F1ApiService {
  static const String _jolpicaBase = 'https://api.jolpi.ca/ergast/f1';
  static const String _openF1Base = 'https://api.openf1.org/v1';

  Future<Map<String, dynamic>> _getJson(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return json.decode(response.body) as Map<String, dynamic>;
    }
    throw Exception('Error ${response.statusCode} al consultar $url');
  }

  Future<List<dynamic>> _getJsonList(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return json.decode(response.body) as List<dynamic>;
    }
    throw Exception('Error ${response.statusCode} al consultar $url');
  }

  // ---------- PILOTOS ----------

  /// Lista de pilotos de una temporada (por defecto la actual).
  Future<List<Driver>> getDrivers({String season = 'current'}) async {
    final data = await _getJson('$_jolpicaBase/$season/drivers.json?limit=100');
    final list = data['MRData']['DriverTable']['Drivers'] as List<dynamic>;
    return list.map((e) => Driver.fromJson(e)).toList();
  }

  /// Clasificación de pilotos de una temporada.
  Future<List<DriverStanding>> getDriverStandings({String season = 'current'}) async {
    final data = await _getJson('$_jolpicaBase/$season/driverStandings.json');
    final lists = data['MRData']['StandingsTable']['StandingsLists'] as List<dynamic>;
    if (lists.isEmpty) return [];
    final standings = lists.first['DriverStandings'] as List<dynamic>;
    return standings.map((e) => DriverStanding.fromJson(e)).toList();
  }

  // ---------- CONSTRUCTORES / ESCUDERÍAS ----------

  Future<List<ConstructorTeam>> getConstructors({String season = 'current'}) async {
    final data = await _getJson('$_jolpicaBase/$season/constructors.json?limit=100');
    final list = data['MRData']['ConstructorTable']['Constructors'] as List<dynamic>;
    return list.map((e) => ConstructorTeam.fromJson(e)).toList();
  }

  Future<List<ConstructorStanding>> getConstructorStandings({String season = 'current'}) async {
    final data = await _getJson('$_jolpicaBase/$season/constructorStandings.json');
    final lists = data['MRData']['StandingsTable']['StandingsLists'] as List<dynamic>;
    if (lists.isEmpty) return [];
    final standings = lists.first['ConstructorStandings'] as List<dynamic>;
    return standings.map((e) => ConstructorStanding.fromJson(e)).toList();
  }

  // ---------- CIRCUITOS ----------

  Future<List<Circuit>> getCircuits({String season = 'current'}) async {
    final data = await _getJson('$_jolpicaBase/$season/circuits.json?limit=100');
    final list = data['MRData']['CircuitTable']['Circuits'] as List<dynamic>;
    return list.map((e) => Circuit.fromJson(e)).toList();
  }

  Future<List<Circuit>> getAllCircuitsEverUsed() async {
    final data = await _getJson('$_jolpicaBase/circuits.json?limit=100');
    final list = data['MRData']['CircuitTable']['Circuits'] as List<dynamic>;
    return list.map((e) => Circuit.fromJson(e)).toList();
  }

  // ---------- CALENDARIO / TEMPORADAS ----------

  Future<List<Race>> getRaceSchedule({String season = 'current'}) async {
    final data = await _getJson('$_jolpicaBase/$season.json?limit=100');
    final list = data['MRData']['RaceTable']['Races'] as List<dynamic>;
    return list.map((e) => Race.fromJson(e)).toList();
  }

  /// Lista de todas las temporadas disponibles (1950-presente).
  Future<List<String>> getSeasons() async {
    final data = await _getJson('$_jolpicaBase/seasons.json?limit=100&offset=0');
    final total = int.tryParse(data['MRData']['total'].toString()) ?? 0;
    final list = data['MRData']['SeasonTable']['Seasons'] as List<dynamic>;
    List<String> seasons = list.map((e) => e['season'].toString()).toList();

    // Si hay más de 100 temporadas, pagina (F1 empezó en 1950, ya son ~75+)
    if (total > 100) {
      final data2 = await _getJson('$_jolpicaBase/seasons.json?limit=100&offset=100');
      final list2 = data2['MRData']['SeasonTable']['Seasons'] as List<dynamic>;
      seasons.addAll(list2.map((e) => e['season'].toString()));
    }
    return seasons.reversed.toList(); // más reciente primero
  }

  // ---------- TEMPORADA ACTUAL EN VIVO (OpenF1) ----------

  /// Última reunión (Grand Prix weekend) registrada.
  Future<Map<String, dynamic>?> getLatestMeeting() async {
    final list = await _getJsonList('$_openF1Base/meetings?year=${DateTime.now().year}');
    if (list.isEmpty) return null;
    return list.last as Map<String, dynamic>;
  }

  /// Últimas posiciones conocidas de una sesión (carrera/clasificación).
  Future<List<dynamic>> getLatestSessionPositions(int sessionKey) async {
    return _getJsonList('$_openF1Base/position?session_key=$sessionKey');
  }

  Future<List<dynamic>> getSessionsForMeeting(int meetingKey) async {
    return _getJsonList('$_openF1Base/sessions?meeting_key=$meetingKey');
  }
}
