
import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../models/parking_slot.dart';

class ParkingSlotWidget extends StatelessWidget {
  final ParkingSlot parkingSlot;
  final bool isSelected;
  final VoidCallback? onTap;

  const ParkingSlotWidget({
    super.key,
    required this.parkingSlot,
    this.isSelected = false,
    this.onTap,
  });

  Color get slotColor {
    if (isSelected) return AppColors.primary;

    switch (parkingSlot.status) {
      case ParkingSlotStatus.available:
        return AppColors.success;
      case ParkingSlotStatus.occupied:
        return AppColors.error;
      case ParkingSlotStatus.reserved:
        return Colors.orange;
      case ParkingSlotStatus.maintenance:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAvailable =
        parkingSlot.status == ParkingSlotStatus.available;

    return InkWell(
      onTap: isAvailable ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 75,
        height: 75,
        decoration: BoxDecoration(
          color: slotColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: slotColor,
            width: isSelected ? 2.5 : 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_parking,
              color: slotColor,
              size: 25,
            ),
            const SizedBox(height: 5),
            Text(
              parkingSlot.slotNumber,
              style: TextStyle(
                color: slotColor,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
