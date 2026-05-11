import '../models/overview_model.dart';
import '../models/activity_model.dart';
import '../models/gps_status_model.dart';
import 'location_service.dart';

class HomeService {
  final LocationService _locationService = LocationService();

  // Simulate API delay
  Future<void> _simulateDelay() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // Fetch overview data
  Future<OverviewModel> getOverview() async {
    await _simulateDelay();
    
    // TODO: Replace with actual API call
    // final response = await http.get(Uri.parse('$baseUrl/overview'));
    // return OverviewModel.fromJson(jsonDecode(response.body));
    
    // Dummy data
    return OverviewModel(
      wellsDone: 2,
      facilities: 0,
      pending: 5,
      lastSync: '2h ago',
    );
  }

  // Fetch activities
  Future<List<ActivityModel>> getActivities() async {
    await _simulateDelay();
    
    // TODO: Replace with actual API call
    // final response = await http.get(Uri.parse('$baseUrl/activities'));
    // final List<dynamic> data = jsonDecode(response.body);
    // return data.map((json) => ActivityModel.fromJson(json)).toList();
    
    // Dummy data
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

  // Fetch GPS status
  Future<GpsStatusModel> getGpsStatus() async {
    try {
      // Get real GPS status from location service
      final position = await _locationService.getCurrentPosition();
      
      if (position != null) {
        return GpsStatusModel(
          isConnected: true,
          accuracy: 'High (${position.accuracy.toStringAsFixed(1)}m)',
          latitude: position.latitude,
          longitude: position.longitude,
        );
      }
      
      // Try to get last saved location
      final lastLocation = await _locationService.getLastLocation();
      if (lastLocation != null) {
        return GpsStatusModel(
          isConnected: false,
          accuracy: 'Last known (${lastLocation.accuracy.toStringAsFixed(1)}m)',
          latitude: lastLocation.latitude,
          longitude: lastLocation.longitude,
        );
      }
    } catch (e) {
      print('Error getting GPS status: $e');
    }
    
    // Default fallback - return mock data for now
    return GpsStatusModel(
      isConnected: true,
      accuracy: 'High (4m)',
      latitude: -6.2088,
      longitude: 106.8456,
    );
  }
}
