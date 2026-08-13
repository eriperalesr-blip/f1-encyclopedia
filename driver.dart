class Driver {
  final String driverId;
  final String code;
  final String? permanentNumber;
  final String givenName;
  final String familyName;
  final String dateOfBirth;
  final String nationality;
  final String url;

  Driver({
    required this.driverId,
    required this.code,
    this.permanentNumber,
    required this.givenName,
    required this.familyName,
    required this.dateOfBirth,
    required this.nationality,
    required this.url,
  });

  String get fullName => '$givenName $familyName';

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      driverId: json['driverId'] ?? '',
      code: json['code'] ?? '???',
      permanentNumber: json['permanentNumber'],
      givenName: json['givenName'] ?? '',
      familyName: json['familyName'] ?? '',
      dateOfBirth: json['dateOfBirth'] ?? '',
      nationality: json['nationality'] ?? '',
      url: json['url'] ?? '',
    );
  }
}

class DriverStanding {
  final Driver driver;
  final String constructorId;
  final String constructorName;
  final String position;
  final String points;
  final String wins;

  DriverStanding({
    required this.driver,
    required this.constructorId,
    required this.constructorName,
    required this.position,
    required this.points,
    required this.wins,
  });

  factory DriverStanding.fromJson(Map<String, dynamic> json) {
    final constructors = json['Constructors'] as List<dynamic>? ?? [];
    final constructor = constructors.isNotEmpty ? constructors.first : {};
    return DriverStanding(
      driver: Driver.fromJson(json['Driver']),
      constructorId: constructor['constructorId'] ?? '',
      constructorName: constructor['name'] ?? 'N/A',
      position: json['position'] ?? '-',
      points: json['points'] ?? '0',
      wins: json['wins'] ?? '0',
    );
  }
}
