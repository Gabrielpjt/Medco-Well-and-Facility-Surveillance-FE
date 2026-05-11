import 'package:flutter/material.dart';
import '../widgets/well_list_item.dart';
import '../../../../shared/models/well_model.dart';
import '../../../../shared/services/well_service.dart';
import '../../../../shared/services/location_service.dart';
import 'well_detail_screen.dart';
import '../../../../app/theme/app_colors.dart';
import 'package:geolocator/geolocator.dart';

class WellsScreen extends StatefulWidget {
  const WellsScreen({Key? key}) : super(key: key);

  @override
  State<WellsScreen> createState() => _WellsScreenState();
}

class _WellsScreenState extends State<WellsScreen> {
  final WellService _wellService = WellService();
  final LocationService _locationService = LocationService();
  bool _isLoading = true;
  List<WellModel> _wells = [];
  Position? _currentPosition;

  @override
  void initState() {
    super.initState();
    _loadWells();
  }

  // Refresh when returning to this screen
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Refresh location when screen becomes visible again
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
        _loadWells();
      }
    } catch (e) {
      print('Error refreshing location: $e');
    }
  }

  Future<void> _loadWells() async {
    setState(() => _isLoading = true);
    
    try {
      // Get current position with fresh data
      _currentPosition = await _locationService.getCurrentPosition();
      
      print('Current position: ${_currentPosition?.latitude}, ${_currentPosition?.longitude}');
      
      // Get wells list
      final wells = await _wellService.getWells();
      
      // Calculate distance for each well
      if (_currentPosition != null) {
        for (var well in wells) {
          if (well.latitude != null && well.longitude != null) {
            final distance = Geolocator.distanceBetween(
              _currentPosition!.latitude,
              _currentPosition!.longitude,
              well.latitude!,
              well.longitude!,
            );
            well.updateDistance(distance);
            print('${well.name}: ${distance}m (${well.latitude}, ${well.longitude})');
          }
        }
        
        // Sort by distance (nearest first)
        wells.sort((a, b) => a.distance.compareTo(b.distance));
      }
      
      setState(() {
        _wells = wells;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading wells: $e');
      setState(() => _isLoading = false);
    }
  }

  void _onWellTap(WellModel well) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WellDetailScreen(well: well),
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
                              'Well Surveillance',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Select a well to start recording data',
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
                        onPressed: _loadWells,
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
                  : _wells.isEmpty
                      ? Center(
                          child: Text(
                            'No wells available',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: _wells.length,
                          itemBuilder: (context, index) {
                            return WellListItem(
                              well: _wells[index],
                              onTap: () => _onWellTap(_wells[index]),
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
