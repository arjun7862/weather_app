import 'package:geolocator/geolocator.dart';

abstract class LocationService {
  Future<Position> getCurrentLocation();
}

class LocationServiceImpl implements LocationService {

  Position? _cachedPosition;
  DateTime? _lastUpdated;

  static const _cacheValidity = Duration(minutes: 2);
  static const _lastKnownValidity = Duration(minutes: 5);

  @override
  Future<Position> getCurrentLocation() async {

    final now = DateTime.now();

    if (_cachedPosition != null && _lastUpdated != null) {
      if (now.difference(_lastUpdated!) < _cacheValidity) {
        return _cachedPosition!;
      }
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
    }

    bool enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      await Geolocator.openLocationSettings();
    }

    final lastPosition =
    await Geolocator.getLastKnownPosition();

    if (lastPosition != null) {
      final lastKnownAge =
      now.difference(lastPosition.timestamp);

      if (lastKnownAge < _lastKnownValidity) {
        _updateCache(lastPosition);
        return lastPosition;
      }
    }

    final currentPosition = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 8),
      ),
    );

    _updateCache(currentPosition);
    return currentPosition;
  }

  void _updateCache(Position position) {
    _cachedPosition = position;
    _lastUpdated = DateTime.now();
  }
}
