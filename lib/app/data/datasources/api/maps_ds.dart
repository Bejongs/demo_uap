import 'package:latlong2/latlong.dart';
import '../../../core/services/location_service.dart';

class MapsRemoteDataSource {
  final LocationService _locationService = LocationService();

  Future<LatLng> getCurrentLatLng() async {
    final position = await _locationService.getCurrentLocation();
    return LatLng(position.latitude, position.longitude);
  }
}
