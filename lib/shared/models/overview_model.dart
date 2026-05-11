class OverviewModel {
  final int wellsDone;
  final int facilities;
  final int pending;
  final String lastSync;

  OverviewModel({
    required this.wellsDone,
    required this.facilities,
    required this.pending,
    required this.lastSync,
  });

  factory OverviewModel.fromJson(Map<String, dynamic> json) {
    return OverviewModel(
      wellsDone: json['wells_done'] ?? 0,
      facilities: json['facilities'] ?? 0,
      pending: json['pending'] ?? 0,
      lastSync: json['last_sync'] ?? 'Never',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'wells_done': wellsDone,
      'facilities': facilities,
      'pending': pending,
      'last_sync': lastSync,
    };
  }

  // Default/mock data for testing
  factory OverviewModel.mock() {
    return OverviewModel(
      wellsDone: 2,
      facilities: 0,
      pending: 5,
      lastSync: '2h ago',
    );
  }
}
