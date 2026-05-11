import 'package:flutter/material.dart';
import '../widgets/facility_list_item.dart';
import '../../../../shared/models/facility_model.dart';
import '../../../../shared/services/facility_service.dart';
import '../../../../shared/services/location_service.dart';
import 'facility_detail_screen.dart';
import '../../../../app/theme/app_colors.dart';
import 'package:geolocator/geolocator.dart';

class FacilitiesScreen extends StatefulWidget {
  const FacilitiesScreen({Key? key}) : super(key: key);

  @override
  State<FacilitiesScreen> createState() => _FacilitiesScreenState();
}

class _FacilitiesScreenState extends State<FacilitiesScreen> {
  final FacilityService _facilityService = FacilityService();
  final LocationService _locationService = LocationService();
  bool _isLoading = true;
  List<FacilityModel> _facilities = [];
  Position? _currentPosition;

  @override
  void initState() {
    super.initState();
    _loadFacilities();
  }

  // Refresh when returning to this screen
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (mounted && !_isLoading) {
      _refreshLocation();
    }
  }

  Future<void> _refreshLocation() async {
    try {
      final newPosition = await _locationService.getCurrentPosition();
      if (newPosition != null && 
          (newPosition.latitude != _currentPosition?.latitude ||
           newPosition.longitude != _currentPosition?.longitude)) {
        _loadFacilities();
      }
    } catch (e) {
      print('Error refreshing location: $e');
    }
  }

  Future<void> _loadFacilities() async {
    setState(() => _isLoading = true);
    
    try {
      // Get current position with fresh data
      _currentPosition = await _locationService.getCurrentPosition();
      
      print('Current position: ${_currentPosition?.latitude}, ${_currentPosition?.longitude}');
      
      // Get facilities list
      final facilities = await _facilityService.getFacilities();
      
      // Calculate distance for each facility
      if (_currentPosition != null) {
        for (var facility in facilities) {
          if (facility.latitude != null && facility.longitude != null) {
            final distance = Geolocator.distanceBetween(
              _currentPosition!.latitude,
              _currentPosition!.longitude,
              facility.latitude!,
              facility.longitude!,
            );
            facility.updateDistance(distance);
            print('${facility.name}: ${distance}m (${facility.latitude}, ${facility.longitude})');
          }
        }
        
        // Sort by distance (nearest first)
        facilities.sort((a, b) => a.distance.compareTo(b.distance));
      }
      
      setState(() {
        _facilities = facilities;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading facilities: $e');
      setState(() => _isLoading = false);
    }
  }

  void _onFacilityTap(FacilityModel facility) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FacilityDetailScreen(facility: facility),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black,
            AppColors.backgroundDark,
            AppColors.backgroundColor,
          ],
          stops: const [0.0, 0.4, 1.0],
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Facility Surveillance',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Select a facility to start inspection',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.refresh,
                          color: AppColors.primaryBlue,
                          size: 28,
                        ),
                        onPressed: _loadFacilities,
                      ),
                    ],
                  ),
                  if (_currentPosition != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.my_location,
                            color: AppColors.success,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Location updated',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.success,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryBlue,
                      ),
                    )
                  : _facilities.isEmpty
                      ? Center(
                          child: Text(
                            'No facilities available',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: _facilities.length,
                          itemBuilder: (context, index) {
                            return FacilityListItem(
                              facility: _facilities[index],
                              onTap: () => _onFacilityTap(_facilities[index]),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
