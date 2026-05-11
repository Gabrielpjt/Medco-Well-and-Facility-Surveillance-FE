import '../models/well_model.dart';

class WellService {
  // Simulate API delay
  Future<void> _simulateDelay() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // Fetch wells list
  Future<List<WellModel>> getWells() async {
    await _simulateDelay();

    // TODO: Replace with actual API call
    // final response = await http.get(Uri.parse('$baseUrl/wells'));
    // final List<dynamic> data = jsonDecode(response.body);
    // return data.map((json) => WellModel.fromJson(json)).toList();

    // Dummy data
    return [
      WellModel(
        id: '1',
        name: 'Well AB-101',
        distance: 0.0,
        status: WellStatus.active,
        latitude: -6.897036056699732,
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
