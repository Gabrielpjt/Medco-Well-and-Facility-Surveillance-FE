class LocationLogModel {
  final String id;
  final double latitude;
  final double longitude;
  final double accuracy;
  final DateTime timestamp;
  final bool isSynced;

  LocationLogModel({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.timestamp,
    this.isSynced = false,
  });

  factory LocationLogModel.fromJson(Map<String, dynamic> json) {
    return LocationLogModel(
      id: json['id'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      accuracy: (json['accuracy'] ?? 0).toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
      isSynced: json['is_synced'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'latitude': latitude,
      'longitude': longitude,
      'accuracy': accuracy,
      'timestamp': timestamp.toIso8601String(),
      'is_synced': isSynced,
    };
  }

  LocationLogModel copyWith({
    String? id,
    double? latitude,
    double? longitude,
    double? accuracy,
    DateTime? timestamp,
    bool? isSynced,
  }) {
    return LocationLogModel(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracy: accuracy ?? this.accuracy,
      timestamp: timestamp ?? this.timestamp,
      isSynced: isSynced ?? this.isSynced,
    );
  }
}
