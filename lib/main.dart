import 'package:courier_app/controller/bookingController.dart';
import 'package:courier_app/controller/themeController.dart';
import 'package:courier_app/controller/trackingController.dart';
import 'package:courier_app/view/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/booking.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(BookingAdapter());
  await Hive.openBox<Booking>('bookings');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controllers
    Get.put(ThemeController());
    Get.put(BookingController());
    Get.put(TrackingController());

    return GetX<ThemeController>(
      builder: (controller) => GetMaterialApp(
        title: 'Courier App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.dark,
        ),
        themeMode:
            controller.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
        home: HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
