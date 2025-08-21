import 'package:courier_app/controller/themeController.dart';
import 'package:courier_app/view/bookingScreen.dart';
import 'package:courier_app/view/recentBooking.dart';
import 'package:courier_app/view/trackingScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  final ThemeController themeController = Get.find();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Courier App'),
        actions: [
          Obx(() => IconButton(
                icon: Icon(themeController.isDarkMode.value
                    ? Icons.light_mode
                    : Icons.dark_mode),
                onPressed: () => themeController.toggleTheme(),
              )),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
            Icon(
              Icons.local_shipping,
              size: 80,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 20),
            Text(
              'Welcome to Courier App',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            _buildMenuButton(
              context,
              'Book Courier',
              Icons.add_box,
              () => Get.to(() => const BookingScreen()),
            ),
            const SizedBox(height: 20),
            _buildMenuButton(
              context,
              'Track Shipment',
              Icons.track_changes,
              () => Get.to(() => TrackingScreen()),
            ),
            const SizedBox(height: 20),
            _buildMenuButton(
              context,
              'Recent Bookings',
              Icons.history,
              () => Get.to(() => RecentBookingsScreen()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String title, IconData icon,
      VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(title),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
