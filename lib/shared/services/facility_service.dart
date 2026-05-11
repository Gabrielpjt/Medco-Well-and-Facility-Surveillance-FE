import '../models/facility_model.dart';

class FacilityService {
  // Simulate API delay
  Future<void> _simulateDelay() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // Fetch facilities list
  Future<List<FacilityModel>> getFacilities() async {
    await _simulateDelay();

    // TODO: Replace with actual API call
    // final response = await http.get(Uri.parse('$baseUrl/facilities'));
    // final List<dynamic> data = jsonDecode(response.body);
    // return data.map((json) => FacilityModel.fromJson(json)).toList();

    // Dummy data
    return [
      FacilityModel(
        id: '1',
        name: 'Separator Alpha',
        type: 'Separator',
        distance: 15.7,
        status: FacilityStatus.active,
        latitude: -6.897036056699731,
        longitude: 107.63913824700124,
      ),
      FacilityModel(
        id: '2',
        name: 'Compressor Beta',
        type: 'Compressor',
        distance: 4610.4,
        status: FacilityStatus.inactive,
        latitude: -6.897036056699731,
        longitude: 107.63913824700124,
      ),
    ];
  }
}
