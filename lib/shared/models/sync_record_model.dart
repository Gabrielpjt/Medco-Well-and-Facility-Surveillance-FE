class SyncRecordModel {
  final String id;
  final String title;
  final String type;
  final DateTime timestamp;
  final SyncStatus status;
  final Map<String, dynamic> data;

  SyncRecordModel({
    required this.id,
    required this.title,
    required this.type,
    required this.timestamp,
    required this.status,
    required this.data,
  });

  factory SyncRecordModel.fromJson(Map<String, dynamic> json) {
    return SyncRecordModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
      status: SyncStatus.fromString(json['status'] ?? 'pending'),
      data: json['data'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'timestamp': timestamp.toIso8601String(),
      'status': status.value,
      'data': data,
    };
  }

  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays == 0) {
      return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${timestamp.day} ${_getMonthName(timestamp.month)} ${timestamp.year}';
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  // Mock data for testing
  static List<SyncRecordModel> mockList() {
    return [
      SyncRecordModel(
        id: '1',
        title: 'Separator Alpha',
        type: 'STORAGE',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: SyncStatus.pending,
        data: {'tank_level': 75, 'capacity': 1000},
      ),
      SyncRecordModel(
        id: '2',
        title: 'Separator Alpha',
        type: 'EQUIPMENT',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        status: SyncStatus.pending,
        data: {'vibration': 'normal', 'temperature': 85},
      ),
      SyncRecordModel(
        id: '3',
        title: 'Well AB-101',
        type: 'WHP',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        status: SyncStatus.synced,
        data: {'tubing_pressure': 1200, 'casing_pressure': 800},
      ),
    ];
  }
}

enum SyncStatus {
  pending('pending'),
  syncing('syncing'),
  synced('synced'),
  failed('failed');

  final String value;
  const SyncStatus(this.value);

  static SyncStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'pending':
        return SyncStatus.pending;
      case 'syncing':
        return SyncStatus.syncing;
      case 'synced':
        return SyncStatus.synced;
      case 'failed':
        return SyncStatus.failed;
      default:
        return SyncStatus.pending;
    }
  }
}
