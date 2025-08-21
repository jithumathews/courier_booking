import 'package:courier_app/controller/trackingController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrackingScreen extends StatelessWidget {
  final TrackingController controller = Get.find();
  final TextEditingController _trackingController = TextEditingController();

  TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Shipment'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _trackingController,
              decoration: const InputDecoration(
                labelText: 'Enter Tracking Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_trackingController.text.isNotEmpty) {
                    controller.trackShipment(_trackingController.text);
                  }
                },
                child: const Text('Track Package'),
              ),
            ),
            const SizedBox(height: 40),
            Obx(() {
              if (controller.isLoading.value) {
                return const CircularProgressIndicator();
              } else if (controller.trackingStatus.value.isNotEmpty) {
                return _buildTrackingCard(context);
              } else {
                return _buildSampleTrackingNumbers();
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              _getStatusIcon(controller.trackingStatus.value),
              size: 60,
              color: _getStatusColor(controller.trackingStatus.value),
            ),
            const SizedBox(height: 16),
            Text(
              'Tracking Number: ${_trackingController.text}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Status: ${controller.trackingStatus.value}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: _getStatusColor(controller.trackingStatus.value),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSampleTrackingNumbers() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Sample Tracking Numbers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildSampleItem('CUR000001', 'Picked Up'),
            _buildSampleItem('CUR000002', 'In Transit'),
            _buildSampleItem('CUR000003', 'Out for Delivery'),
            _buildSampleItem('CUR000004', 'Delivered'),
          ],
        ),
      ),
    );
  }

  Widget _buildSampleItem(String trackingNumber, String status) {
    return ListTile(
      leading: Icon(
        _getStatusIcon(status),
        color: _getStatusColor(status),
      ),
      title: Text(trackingNumber),
      subtitle: Text(status),
      onTap: () {
        _trackingController.text = trackingNumber;
        controller.trackShipment(trackingNumber);
      },
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Picked Up':
        return Icons.price_check_rounded;
      case 'In Transit':
        return Icons.local_shipping;
      case 'Out for Delivery':
        return Icons.delivery_dining;
      case 'Delivered':
        return Icons.check_circle;
      default:
        return Icons.error;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Picked Up':
        return Colors.orange;
      case 'In Transit':
        return Colors.blue;
      case 'Out for Delivery':
        return Colors.purple;
      case 'Delivered':
        return Colors.green;
      default:
        return Colors.red;
    }
  }
}
