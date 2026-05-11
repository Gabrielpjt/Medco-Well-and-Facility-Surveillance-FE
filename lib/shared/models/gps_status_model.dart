class GpsStatusModel {
  final bool isConnected;
  final String accuracy;
  final double? latitude;
  final double? longitude;

  GpsStatusModel({
    required this.isConnected,
    required this.accuracy,
    this.latitude,
    this.longitude,
  });

  factory GpsStatusModel.fromJson(Map<String, dynamic> json) {
    return GpsStatusModel(
      isConnected: json['is_connected'] ?? false,
      accuracy: json['accuracy'] ?? 'Unknown',
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_connected': isConnected,
      'accuracy': accuracy,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // Mock data for testing
  factory GpsStatusModel.mock() {
    return GpsStatusModel(
      isConnected: true,
      accuracy: 'High (4m)',
      latitude: -6.2088,
      longitude: 106.8456,
    );
  }
}
