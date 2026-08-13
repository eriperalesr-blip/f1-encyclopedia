class Circuit {
  final String circuitId;
  final String circuitName;
  final String locality;
  final String country;
  final double lat;
  final double lng;
  final String url;

  Circuit({
    required this.circuitId,
    required this.circuitName,
    required this.locality,
    required this.country,
    required this.lat,
    required this.lng,
    required this.url,
  });

  factory Circuit.fromJson(Map<String, dynamic> json) {
    final location = json['Location'] ?? {};
    return Circuit(
      circuitId: json['circuitId'] ?? '',
      circuitName: json['circuitName'] ?? '',
      locality: location['locality'] ?? '',
      country: location['country'] ?? '',
      lat: double.tryParse(location['lat']?.toString() ?? '') ?? 0.0,
      lng: double.tryParse(location['long']?.toString() ?? '') ?? 0.0,
      url: json['url'] ?? '',
    );
  }
}
