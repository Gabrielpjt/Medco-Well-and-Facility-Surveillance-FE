import 'package:flutter/material.dart';
import '../widgets/home_header.dart';
import '../widgets/gps_status_card.dart';
import '../widgets/quick_overview_section.dart';
import '../widgets/recent_activity_section.dart';
import '../widgets/bottom_navigation.dart';
import '../../../../shared/models/overview_model.dart';
import '../../../../shared/models/activity_model.dart';
import '../../../../shared/models/gps_status_model.dart';
import '../../../../shared/services/home_service.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../wells/presentation/screens/wells_screen.dart';
import '../../../facilities/presentation/screens/facilities_screen.dart';
import '../../../sync/presentation/screens/sync_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({
    Key? key,
    required this.userName,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeService _homeService = HomeService();
  int _selectedIndex = 0;
  bool _isLoading = true;
  
  OverviewModel? _overview;
  List<ActivityModel> _activities = [];
  GpsStatusModel? _gpsStatus;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    
    try {
      final results = await Future.wait([
        _homeService.getOverview(),
        _homeService.getActivities(),
        _homeService.getGpsStatus(),
      ]);
      
      setState(() {
        _overview = results[0] as OverviewModel;
        _activities = results[1] as List<ActivityModel>;
        _gpsStatus = results[2] as GpsStatusModel;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _onNavigationTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _selectedIndex == 0 ? _buildHomeContent() : _buildOtherScreens(),
      bottomNavigationBar: CustomBottomNavigation(
        selectedIndex: _selectedIndex,
        onTap: _onNavigationTapped,
      ),
    );
  }

  Widget _buildHomeContent() {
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
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue))
            : (_overview == null || _gpsStatus == null)
                ? const Center(child: Text('No data available', style: TextStyle(color: AppColors.textSecondary)))
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HomeHeader(userName: widget.userName),
                        const SizedBox(height: 24),
                        GpsStatusCard(gpsStatus: _gpsStatus!),
                        const SizedBox(height: 32),
                        QuickOverviewSection(overview: _overview!),
                        const SizedBox(height: 32),
                        RecentActivitySection(activities: _activities),
                        const SizedBox(height: 80),
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _buildOtherScreens() {
    switch (_selectedIndex) {
      case 1:
        return const WellsScreen();
      case 2:
        return const FacilitiesScreen();
      case 3:
        return const SyncScreen();
      default:
        return _buildHomeContent();
    }
  }

  Widget _buildPlaceholder(String title) {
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
      child: Center(
        child: Text(
          '$title Screen',
          style: const TextStyle(
            fontSize: 24,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
