class WellModel {
  final String id;
  final String name;
  double distance;
  final WellStatus status;
  final double? latitude;
  final double? longitude;

  WellModel({
    required this.id,
    required this.name,
    required this.distance,
    required this.status,
    this.latitude,
    this.longitude,
  });

  factory WellModel.fromJson(Map<String, dynamic> json) {
    return WellModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      distance: (json['distance'] ?? 0).toDouble(),
      status: WellStatus.fromString(json['status'] ?? 'active'),
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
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
  static List<WellModel> mockList() {
    return [
      WellModel(
        id: '1',
        name: 'Well AB-101',
        distance: 0.0,
        status: WellStatus.active,
        latitude: -6.897036056699731,
        longitude: 107.63913824700124,
      ),
      WellModel(
        id: '2',
        name: 'Well AB-102',
        distance: 15.7,
        status: WellStatus.active,
        latitude: -6.897036056699731,
        longitude: 107.63913824700124,
      ),
      WellModel(
        id: '3',
        name: 'Well AB-103',
        distance: 5028.4,
        status: WellStatus.inactive,
        latitude: -6.2500,
        longitude: 106.9000,
      ),
    ];
  }
}

enum WellStatus {
  active('active'),
  inactive('inactive'),
  maintenance('maintenance');

  final String value;
  const WellStatus(this.value);

  static WellStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'active':
        return WellStatus.active;
      case 'inactive':
        return WellStatus.inactive;
      case 'maintenance':
        return WellStatus.maintenance;
      default:
        return WellStatus.active;
    }
  }
}
