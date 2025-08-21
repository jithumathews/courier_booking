import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/booking.dart';
import 'dart:math';

class BookingController extends GetxController {
  final Box<Booking> _bookingBox = Hive.box<Booking>('bookings');

  var bookings = <Booking>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBookings();
  }

  void loadBookings() {
    bookings.value = _bookingBox.values.toList().reversed.toList();
  }

  String generateTrackingNumber() {
    var random = Random();
    return 'CUR${random.nextInt(999999).toString().padLeft(6, '0')}';
  }

  Future<void> addBooking(Booking booking) async {
    await _bookingBox.add(booking);
    loadBookings();
  }

  double calculatePrice(double weight) {
    return weight * 10;
  }
}
