class ConstructorTeam {
  final String constructorId;
  final String name;
  final String nationality;
  final String url;

  ConstructorTeam({
    required this.constructorId,
    required this.name,
    required this.nationality,
    required this.url,
  });

  factory ConstructorTeam.fromJson(Map<String, dynamic> json) {
    return ConstructorTeam(
      constructorId: json['constructorId'] ?? '',
      name: json['name'] ?? '',
      nationality: json['nationality'] ?? '',
      url: json['url'] ?? '',
    );
  }
}

class ConstructorStanding {
  final ConstructorTeam constructor;
  final String position;
  final String points;
  final String wins;

  ConstructorStanding({
    required this.constructor,
    required this.position,
    required this.points,
    required this.wins,
  });

  factory ConstructorStanding.fromJson(Map<String, dynamic> json) {
    return ConstructorStanding(
      constructor: ConstructorTeam.fromJson(json['Constructor']),
      position: json['position'] ?? '-',
      points: json['points'] ?? '0',
      wins: json['wins'] ?? '0',
    );
  }
}
