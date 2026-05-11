class FacilityModel {
  final String id;
  final String name;
  final String type;
  double distance;
  final FacilityStatus status;
  final double? latitude;
  final double? longitude;

  FacilityModel({
    required this.id,
    required this.name,
    required this.type,
    required this.distance,
    required this.status,
    this.latitude,
    this.longitude,
  });

  factory FacilityModel.fromJson(Map<String, dynamic> json) {
    return FacilityModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      distance: (json['distance'] ?? 0).toDouble(),
      status: FacilityStatus.fromString(json['status'] ?? 'active'),
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'distance': distance,
      'status': status.value,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  String get distanceText {
    if (distance < 1) {
      return '${(distance * 1000).toStringAsFixed(1)}m from you';
    } else if (distance < 1000) {
      return '${distance.toStringAsFixed(1)}m from you';
    } else {
      return '${(distance / 1000).toStringAsFixed(1)}km from you';
    }
  }

  // Update distance (used when calculating from current location)
  void updateDistance(double newDistance) {
    distance = newDistance;
  }

  // Mock data for testing
  static List<FacilityModel> mockList() {
    return [
      FacilityModel(
        id: '1',
        name: 'Separator Alpha',
        type: 'Separator',
        distance: 15.7,
        status: FacilityStatus.active,
        latitude: -6.2090,
        longitude: 106.8460,
      ),
      FacilityModel(
        id: '2',
        name: 'Compressor Beta',
        type: 'Compressor',
        distance: 4610.4,
        status: FacilityStatus.inactive,
        latitude: -6.2500,
        longitude: 106.9000,
      ),
    ];
  }
}

enum FacilityStatus {
  active('active'),
  inactive('inactive'),
  maintenance('maintenance');

  final String value;
  const FacilityStatus(this.value);

  static FacilityStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'active':
        return FacilityStatus.active;
      case 'inactive':
        return FacilityStatus.inactive;
      case 'maintenance':
        return FacilityStatus.maintenance;
      default:
        return FacilityStatus.active;
    }
  }
}
