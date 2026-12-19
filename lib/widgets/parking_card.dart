
import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/utils/app_helpers.dart';
import '../models/parking_lot.dart';

class ParkingCard extends StatelessWidget {
  final ParkingLot parkingLot;
  final VoidCallback onTap;
  final VoidCallback? onDirectionsTap;

  const ParkingCard({
    super.key,
    required this.parkingLot,
    required this.onTap,
    this.onDirectionsTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasSlots = parkingLot.hasAvailableSlots;

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: double.infinity,
              color: AppColors.primaryLight,
              child: const Icon(
                Icons.local_parking,
                size: 55,
                color: AppColors.primary,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          parkingLot.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(parkingLot.rating.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 17,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          parkingLot.address,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppHelpers.formatPrice(parkingLot.hourlyRate),
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${parkingLot.availableSlots} slots available',
                        style: TextStyle(
                          color: hasSlots
                              ? AppColors.success
                              : AppColors.error,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onTap,
                          child: const Text('View Details'),
                        ),
                      ),
                      if (onDirectionsTap != null) ...[
                        const SizedBox(width: 10),
                        IconButton(
                          onPressed: onDirectionsTap,
                          tooltip: 'Get directions',
                          icon: const Icon(
                            Icons.directions,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
