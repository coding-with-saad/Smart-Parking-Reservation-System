
import 'package:flutter/material.dart';

enum ParkingSlotStatus {
  available,
  occupied,
  selected,
}

class ParkingSlotWidget extends StatelessWidget {
  final String slotNumber;
  final ParkingSlotStatus status;
  final VoidCallback? onTap;

  const ParkingSlotWidget({
    super.key,
    required this.slotNumber,
    required this.status,
    this.onTap,
  });

  Color get _backgroundColor {
    switch (status) {
      case ParkingSlotStatus.available:
        return Colors.green.shade50;
      case ParkingSlotStatus.occupied:
        return Colors.red.shade50;
      case ParkingSlotStatus.selected:
        return Colors.orange.shade50;
    }
  }

  Color get _borderColor {
    switch (status) {
      case ParkingSlotStatus.available:
        return Colors.green;
      case ParkingSlotStatus.occupied:
        return Colors.red;
      case ParkingSlotStatus.selected:
        return Colors.orange;
    }
  }

  IconData get _icon {
    switch (status) {
      case ParkingSlotStatus.available:
        return Icons.local_parking;
      case ParkingSlotStatus.occupied:
        return Icons.block;
      case ParkingSlotStatus.selected:
        return Icons.check_circle;
    }
  }

  String get _statusText {
    switch (status) {
      case ParkingSlotStatus.available:
        return 'Available';
      case ParkingSlotStatus.occupied:
        return 'Occupied';
      case ParkingSlotStatus.selected:
        return 'Selected';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOccupied = status == ParkingSlotStatus.occupied;

    return InkWell(
      onTap: isOccupied ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _borderColor,
            width: status == ParkingSlotStatus.selected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _icon,
              color: _borderColor,
              size: 27,
            ),
            const SizedBox(height: 6),
            Text(
              slotNumber,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              _statusText,
              style: TextStyle(
                fontSize: 10,
                color: _borderColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
