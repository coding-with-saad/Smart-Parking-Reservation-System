import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/parking_provider.dart';

class VehicleTypeSelector extends StatelessWidget {
  const VehicleTypeSelector({super.key});

  static const List<Map<String, dynamic>> _types = [
    {'name': 'Car', 'icon': Icons.directions_car},
    {'name': 'Bike', 'icon': Icons.two_wheeler},
    {'name': 'Truck', 'icon': Icons.local_shipping},
    {'name': 'Rickshaw', 'icon': Icons.electric_rickshaw},
    {'name': 'Other', 'icon': Icons.more_horiz},
  ];

  @override
  Widget build(BuildContext context) {
    final parkingProvider = context.watch<ParkingProvider>();
    final selected = parkingProvider.selectedVehicleType;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: _types.map((typeMap) {
          final String name = typeMap['name'] as String;
          final IconData icon = typeMap['icon'] as IconData;
          final isSelected = selected == name;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              avatar: Icon(
                icon,
                size: 18,
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.primary,
              ),
              label: Text(name),
              selected: isSelected,
              onSelected: (bool isSel) {
                if (isSel) {
                  context.read<ParkingProvider>().setSelectedVehicleType(name);
                }
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
