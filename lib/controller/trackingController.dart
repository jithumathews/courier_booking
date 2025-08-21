import 'package:get/get.dart';

class TrackingController extends GetxController {
  var trackingStatus = ''.obs;
  var isLoading = false.obs;

  final Map<String, String> _mockTrackingData = {
    'CUR000001': 'Picked Up',
    'CUR000002': 'In Transit',
    'CUR000003': 'Out for Delivery',
    'CUR000004': 'Delivered',
  };

  Future<void> trackShipment(String trackingNumber) async {
    isLoading.value = true;

    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    if (_mockTrackingData.containsKey(trackingNumber)) {
      trackingStatus.value = _mockTrackingData[trackingNumber]!;
    } else {
      trackingStatus.value = 'Package not found';
    }

    isLoading.value = false;
  }
}
