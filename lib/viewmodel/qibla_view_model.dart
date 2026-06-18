import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:math' as math;
import 'dart:async';
class QiblaViewModel extends ChangeNotifier {
  StreamSubscription<CompassEvent>? _compassSubscription;
  double? _compassHeading;
  double? _qiblaAngle;
  bool _hasSensor = false;
  bool _isLoading = true;
  String? _error;
  Position? _position;

  double? get compassHeading => _compassHeading;
  double? get qiblaAngle => _qiblaAngle;
  bool get hasSensor => _hasSensor;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Angle of needle relative to screen (pointing toward Qibla)
  double get needleAngle {
    if (_compassHeading == null || _qiblaAngle == null) return 0;
    return (_qiblaAngle! - _compassHeading!) * math.pi / 180;
  }

  Future<void> initialize() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Check compass availability
      final events = await FlutterCompass.events!.first.timeout(
        const Duration(seconds: 3),
        onTimeout: () => throw Exception('Sensor tidak tersedia'),
      );
      _hasSensor = events.heading != null;

      // Get location for Qibla calculation
      await _getLocation();

      // Start listening to compass
      if (_hasSensor) {
        _compassSubscription = FlutterCompass.events?.listen((event) {
          _compassHeading = event.heading;
          notifyListeners();
        });
      }
    } catch (e) {
      _hasSensor = false;
      _error = 'Kompas tidak tersedia di perangkat ini.';
      // Still calculate Qibla from Jakarta default
      _calculateQiblaFromCoords(-6.2088, 106.8456);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _calculateQiblaFromCoords(-6.2088, 106.8456); // Jakarta default
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        _calculateQiblaFromCoords(-6.2088, 106.8456);
        return;
      }

      _position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      ).timeout(const Duration(seconds: 10));

      _calculateQiblaFromCoords(_position!.latitude, _position!.longitude);
    } catch (e) {
      _calculateQiblaFromCoords(-6.2088, 106.8456);
    }
  }

  void _calculateQiblaFromCoords(double lat, double lon) {
    // Kaaba coordinates
    const double meccaLat = 21.4225;
    const double meccaLon = 39.8262;

    final double latRad = lat * math.pi / 180;
    final double lonRad = lon * math.pi / 180;
    final double meccaLatRad = meccaLat * math.pi / 180;
    final double meccaLonRad = meccaLon * math.pi / 180;

    final double deltaLon = meccaLonRad - lonRad;
    final double y = math.sin(deltaLon) * math.cos(meccaLatRad);
    final double x = math.cos(latRad) * math.sin(meccaLatRad) -
        math.sin(latRad) * math.cos(meccaLatRad) * math.cos(deltaLon);

    double bearing = math.atan2(y, x) * 180 / math.pi;
    _qiblaAngle = (bearing + 360) % 360;
    notifyListeners();
  }

  @override
  void dispose() {
    _compassSubscription?.cancel();
    super.dispose();
  }
}
