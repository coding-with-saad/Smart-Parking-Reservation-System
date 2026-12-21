
import 'package:flutter/material.dart';
import '../models/parking_slot.dart';

class ParkingSlotWidget extends StatelessWidget {
  final String slotNumber;
  final ParkingSlotStatus status;
  final bool isSelected;
  final VoidCallback? onTap;

  const ParkingSlotWidget({
    super.key,
    required this.slotNumber,
    required this.status,
    this.isSelected = false,
    this.onTap,
  });

  Color get _backgroundColor {
    if (isSelected) return Colors.orange.shade50;

    switch (status) {
      case ParkingSlotStatus.available:
        return Colors.green.shade50;
      case ParkingSlotStatus.occupied:
        return Colors.red.shade50;
      case ParkingSlotStatus.reserved:
        return Colors.orange.shade50;
      case ParkingSlotStatus.maintenance:
        return Colors.grey.shade200;
    }
  }

  Color get _borderColor {
    if (isSelected) return Colors.orange;

    switch (status) {
      case ParkingSlotStatus.available:
        return Colors.green;
      case ParkingSlotStatus.occupied:
        return Colors.red;
      case ParkingSlotStatus.reserved:
        return Colors.orange;
      case ParkingSlotStatus.maintenance:
        return Colors.grey;
    }
  }

  IconData get _icon {
    if (isSelected) return Icons.check_circle;

    switch (status) {
      case ParkingSlotStatus.available:
        return Icons.local_parking;
      case ParkingSlotStatus.occupied:
        return Icons.block;
      case ParkingSlotStatus.reserved:
        return Icons.event_busy;
      case ParkingSlotStatus.maintenance:
        return Icons.build;
    }
  }

  String get _statusText {
    if (isSelected) return 'Selected';

    switch (status) {
      case ParkingSlotStatus.available:
        return 'Available';
      case ParkingSlotStatus.occupied:
        return 'Occupied';
      case ParkingSlotStatus.reserved:
        return 'Reserved';
      case ParkingSlotStatus.maintenance:
        return 'Maintenance';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUnavailable =
        status != ParkingSlotStatus.available;

    return InkWell(
      onTap: isUnavailable ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _borderColor,
            width: isSelected ? 2 : 1,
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
