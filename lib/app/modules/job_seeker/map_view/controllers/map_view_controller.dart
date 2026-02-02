import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapViewController extends GetxController {
  GoogleMapController? mapController;
  
  // Job location data from arguments
  late String jobTitle;
  late String location;
  late String address;
  late LatLng jobLocation;
  
  final markers = <Marker>{}.obs;
  final currentLocation = const LatLng(25.2048, 55.2708).obs; // Dubai default
  final mapType = MapType.normal.obs;

  @override
  void onInit() {
    super.onInit();
    // Get data from arguments
    final args = Get.arguments as Map<String, dynamic>?;
    jobTitle = args?['jobTitle'] ?? 'Job Location';
    location = args?['location'] ?? 'Location';
    address = args?['address'] ?? '';
    
    // For demo, using Dubai coordinates
    jobLocation = const LatLng(25.2048, 55.2708);
    
    // Add marker for job location
    markers.add(
      Marker(
        markerId: const MarkerId('job_location'),
        position: jobLocation,
        infoWindow: InfoWindow(
          title: location,
          snippet: address,
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  void toggleMapType() {
    if (mapType.value == MapType.normal) {
      mapType.value = MapType.satellite;
    } else {
      mapType.value = MapType.normal;
    }
  }

  void zoomIn() {
    mapController?.animateCamera(CameraUpdate.zoomIn());
  }

  void zoomOut() {
    mapController?.animateCamera(CameraUpdate.zoomOut());
  }

  void goToMyLocation() {
    mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: currentLocation.value,
          zoom: 15.0,
        ),
      ),
    );
  }

  void goToJobLocation() {
    mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: jobLocation,
          zoom: 16.0,
        ),
      ),
    );
  }

  @override
  void onClose() {
    mapController?.dispose();
    super.onClose();
  }
}
