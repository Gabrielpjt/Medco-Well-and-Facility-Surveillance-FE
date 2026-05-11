class ActivityModel {
  final String id;
  final String title;
  final String description;
  final String time;
  final ActivityType type;
  final ActivityStatus status;

  ActivityModel({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    required this.type,
    required this.status,
  });

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      time: json['time'] ?? '',
      type: ActivityType.fromString(json['type'] ?? 'well'),
      status: ActivityStatus.fromString(json['status'] ?? 'completed'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'time': time,
      'type': type.value,
      'status': status.value,
    };
  }

  // Mock data for testing
  static List<ActivityModel> mockList() {
    return [
      ActivityModel(
        id: '1',
        title: 'Well AB-101',
        description: 'Survey completed successfully',
        time: '09:40AM',
        type: ActivityType.well,
        status: ActivityStatus.completed,
      ),
      ActivityModel(
        id: '2',
        title: 'Facility XY-05',
        description: 'Inspection in progress',
        time: '08:15AM',
        type: ActivityType.facility,
        status: ActivityStatus.inProgress,
      ),
      ActivityModel(
        id: '3',
        title: 'Well CD-202',
        description: 'Pending review',
        time: 'Yesterday',
        type: ActivityType.well,
        status: ActivityStatus.pending,
      ),
    ];
  }
}

enum ActivityType {
  well('well'),
  facility('facility'),
  sync('sync');

  final String value;
  const ActivityType(this.value);

  static ActivityType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'well':
        return ActivityType.well;
      case 'facility':
        return ActivityType.facility;
      case 'sync':
        return ActivityType.sync;
      default:
        return ActivityType.well;
    }
  }
}

enum ActivityStatus {
  completed('completed'),
  inProgress('in_progress'),
  pending('pending'),
  failed('failed');

  final String value;
  const ActivityStatus(this.value);

  static ActivityStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'completed':
        return ActivityStatus.completed;
      case 'in_progress':
        return ActivityStatus.inProgress;
      case 'pending':
        return ActivityStatus.pending;
      case 'failed':
        return ActivityStatus.failed;
      default:
        return ActivityStatus.completed;
    }
  }
}
