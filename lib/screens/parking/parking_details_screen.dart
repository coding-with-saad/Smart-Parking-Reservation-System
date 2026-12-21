
import 'package:flutter/material.dart';

import '../../models/parking_lot.dart';
import 'slot_selection_screen.dart';

class ParkingDetailsScreen extends StatelessWidget {
  final ParkingLot parkingLot;

  const ParkingDetailsScreen({
    super.key,
    required this.parkingLot,
  });

  @override
  Widget build(BuildContext context) {
    final lot = parkingLot;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parking Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: lot.imageUrl.isNotEmpty
                  ? Image.network(
                lot.imageUrl,
                height: 210,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _imagePlaceholder();
                },
              )
                  : _imagePlaceholder(),
            ),

            const SizedBox(height: 18),

            Text(
              lot.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 19),
                const SizedBox(width: 5),
                Expanded(
                  child: Text('${lot.address}, ${lot.city}'),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 5),
                Text(lot.rating.toStringAsFixed(1)),
                const Spacer(),
                Icon(
                  lot.isOpen ? Icons.check_circle : Icons.cancel,
                  color: lot.isOpen ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 5),
                Text(lot.isOpen ? 'Open' : 'Closed'),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: _infoItem(
                        'Available Slots',
                        '${lot.availableSlots}',
                        Icons.local_parking,
                      ),
                    ),
                    Expanded(
                      child: _infoItem(
                        'Total Slots',
                        '${lot.totalSlots}',
                        Icons.garage_outlined,
                      ),
                    ),
                    Expanded(
                      child: _infoItem(
                        'Hourly Rate',
                        'Rs. ${lot.hourlyRate.toStringAsFixed(0)}',
                        Icons.payments_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'About this Parking',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              lot.description.isEmpty
                  ? 'No description available.'
                  : lot.description,
            ),

            const SizedBox(height: 20),

            const Text(
              'Amenities',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            if (lot.amenities.isEmpty)
              const Text('No amenities listed.')
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: lot.amenities.map((amenity) {
                  return Chip(
                    avatar: const Icon(
                      Icons.check_circle_outline,
                      size: 17,
                    ),
                    label: Text(amenity),
                  );
                }).toList(),
              ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: lot.isOpen && lot.hasAvailableSlots
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SlotSelectionScreen(
                        parkingLot: lot,
                      ),
                    ),
                  );
                }
                    : null,
                icon: const Icon(Icons.event_available),
                label: const Text('Select Parking Slot'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 25),
        const SizedBox(height: 8),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      height: 210,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.local_parking,
        size: 70,
        color: Colors.grey,
      ),
    );
  }
}
