import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app/app.dart';
import 'core/storage/local_storage_service.dart';
import 'shared/services/location_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  
  // Initialize services
  await _initializeServices();
  
  runApp(const MyApp());
}

Future<void> _initializeServices() async {
  try {
    // Initialize local storage
    await LocalStorageService().init();
    
    // Initialize location service
    final locationService = LocationService();
    await locationService.startTracking();
    
    print('Services initialized successfully');
  } catch (e) {
    print('Failed to initialize services: $e');
  }
}
