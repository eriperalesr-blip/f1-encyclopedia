import 'circuit.dart';

class Race {
  final String season;
  final String round;
  final String raceName;
  final Circuit circuit;
  final String date;
  final String? time;

  Race({
    required this.season,
    required this.round,
    required this.raceName,
    required this.circuit,
    required this.date,
    this.time,
  });

  DateTime? get dateTime {
    try {
      return DateTime.parse('$date${time != null ? 'T$time' : ''}');
    } catch (_) {
      return null;
    }
  }

  factory Race.fromJson(Map<String, dynamic> json) {
    return Race(
      season: json['season'] ?? '',
      round: json['round'] ?? '',
      raceName: json['raceName'] ?? '',
      circuit: Circuit.fromJson(json['Circuit']),
      date: json['date'] ?? '',
      time: json['time'],
    );
  }
}
