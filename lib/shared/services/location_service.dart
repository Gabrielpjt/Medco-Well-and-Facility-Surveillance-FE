import 'dart:async';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/location_log_model.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  StreamSubscription<Position>? _positionStream;
  StreamSubscription<ConnectivityResult>? _connectivityStream;
  bool _isOnline = true;
  Position? _lastPosition;
  final List<LocationLogModel> _offlineQueue = [];

  static const String _lastLocationKey = 'last_location';
  static const String _offlineQueueKey = 'offline_queue';

  // Start tracking location
  Future<void> startTracking() async {
    try {
      // Check and request permissions
      final hasPermission = await _checkPermissions();
      if (!hasPermission) {
        print('Location permission denied');
        return;
      }

      // Load offline queue from storage
      await _loadOfflineQueue();

      // Start connectivity monitoring
      _startConnectivityMonitoring();

      // Start location tracking
      _startLocationTracking();
      
      print('Location tracking started successfully');
    } catch (e) {
      print('Error starting location tracking: $e');
    }
  }

  // Stop tracking
  void stopTracking() {
    _positionStream?.cancel();
    _connectivityStream?.cancel();
  }

  // Check location permissions
  Future<bool> _checkPermissions() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  // Start location tracking
  void _startLocationTracking() {
    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Update every 10 meters
    );

    _positionStream = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((Position position) {
      _lastPosition = position;
      _handleNewLocation(position);
    });
  }

  // Start connectivity monitoring
  void _startConnectivityMonitoring() {
    _connectivityStream = Connectivity().onConnectivityChanged.listen(
      (ConnectivityResult result) {
        final wasOffline = !_isOnline;
        _isOnline = result != ConnectivityResult.none;

        // If back online, sync offline queue
        if (wasOffline && _isOnline) {
          _syncOfflineQueue();
        }
      },
    );
  }

  // Handle new location
  void _handleNewLocation(Position position) {
    final locationLog = LocationLogModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      latitude: position.latitude,
      longitude: position.longitude,
      accuracy: position.accuracy,
      timestamp: DateTime.now(),
      isSynced: false,
    );

    if (_isOnline) {
      // Send to server immediately
      _sendLocationToServer(locationLog);
    } else {
      // Save to offline queue
      _addToOfflineQueue(locationLog);
    }

    // Always save last location locally
    _saveLastLocation(locationLog);
  }

  // Send location to server
  Future<void> _sendLocationToServer(LocationLogModel location) async {
    try {
      // TODO: Replace with actual API call
      // final response = await http.post(
      //   Uri.parse('$baseUrl/locations'),
      //   body: jsonEncode(location.toJson()),
      // );
      
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      print('Location sent to server: ${location.latitude}, ${location.longitude}');
    } catch (e) {
      // If failed, add to offline queue
      _addToOfflineQueue(location);
    }
  }

  // Add to offline queue
  void _addToOfflineQueue(LocationLogModel location) {
    _offlineQueue.add(location);
    _saveOfflineQueue();
    print('Location saved to offline queue: ${location.latitude}, ${location.longitude}');
  }

  // Sync offline queue when back online
  Future<void> _syncOfflineQueue() async {
    if (_offlineQueue.isEmpty) return;

    print('Syncing ${_offlineQueue.length} offline locations...');

    final locationsToSync = List<LocationLogModel>.from(_offlineQueue);
    _offlineQueue.clear();

    for (final location in locationsToSync) {
      try {
        await _sendLocationToServer(location);
      } catch (e) {
        // If failed again, add back to queue
        _offlineQueue.add(location);
      }
    }

    _saveOfflineQueue();
    print('Sync completed. Remaining in queue: ${_offlineQueue.length}');
  }

  // Save last location to local storage
  Future<void> _saveLastLocation(LocationLogModel location) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastLocationKey, jsonEncode(location.toJson()));
  }

  // Load last location from local storage
  Future<LocationLogModel?> getLastLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_lastLocationKey);
    
    if (jsonString != null) {
      return LocationLogModel.fromJson(jsonDecode(jsonString));
    }
    
    return null;
  }

  // Save offline queue to local storage
  Future<void> _saveOfflineQueue() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _offlineQueue.map((loc) => loc.toJson()).toList();
    await prefs.setString(_offlineQueueKey, jsonEncode(jsonList));
  }

  // Load offline queue from local storage
  Future<void> _loadOfflineQueue() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_offlineQueueKey);
    
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      _offlineQueue.clear();
      _offlineQueue.addAll(
        jsonList.map((json) => LocationLogModel.fromJson(json)),
      );
      print('Loaded ${_offlineQueue.length} locations from offline queue');
    }
  }

  // Get current position
  Future<Position?> getCurrentPosition() async {
    try {
      // Return last position if available
      if (_lastPosition != null) {
        return _lastPosition;
      }
      
      // Try to get current position with timeout
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          print('Getting current position timed out');
          return _lastPosition ?? Position(
            latitude: -6.2088,
            longitude: 106.8456,
            timestamp: DateTime.now(),
            accuracy: 4.0,
            altitude: 0.0,
            heading: 0.0,
            speed: 0.0,
            speedAccuracy: 0.0,
            altitudeAccuracy: 0.0,
            headingAccuracy: 0.0,
          );
        },
      );
    } catch (e) {
      print('Error getting current position: $e');
      return _lastPosition;
    }
  }

  // Check if online
  bool get isOnline => _isOnline;

  // Get offline queue count
  int get offlineQueueCount => _offlineQueue.length;
}
