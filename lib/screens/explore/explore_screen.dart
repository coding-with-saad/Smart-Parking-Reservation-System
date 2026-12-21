import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/parking_lot.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/parking_card.dart';
import '../../widgets/vehicle_type_selector.dart';
import '../parking/parking_details_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  bool _availableOnly = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ParkingProvider>().loadParkingLots();
    });
  }

  List<ParkingLot> _filterParkingLots(ParkingProvider provider) {
    var lots = _availableOnly
        ? provider.availableParkingLots
        : provider.eligibleParkingLots;

    if (_searchQuery.isNotEmpty) {
      lots = lots.where((lot) {
        final query = _searchQuery.toLowerCase();

        return lot.name.toLowerCase().contains(query) ||
            lot.address.toLowerCase().contains(query) ||
            lot.city.toLowerCase().contains(query);
      }).toList();
    }

    return lots;
  }

  Future<void> _refresh() async {
    await context.read<ParkingProvider>().loadParkingLots();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore Parking'), centerTitle: true),
      body: Consumer<ParkingProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.parkingLots.isEmpty) {
            return const LoadingWidget(message: 'Finding parking locations...');
          }

          if (provider.errorMessage != null && provider.parkingLots.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.wifi_off,
              title: 'Unable to Load Parking',
              message: provider.errorMessage!,
              buttonText: 'Retry',
              onButtonPressed: _refresh,
            );
          }

          final lots = _filterParkingLots(provider);

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value.trim();
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by name, address or city',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Vehicle Type',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const SizedBox(height: 4),
                const VehicleTypeSelector(),

                const SizedBox(height: 8),

                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Available parking only'),
                  value: _availableOnly,
                  onChanged: (value) {
                    setState(() {
                      _availableOnly = value;
                    });
                  },
                ),

                const SizedBox(height: 12),

                Text(
                  '${lots.length} parking locations found',
                  style: Theme.of(context).textTheme.titleMedium,
                ),

                const SizedBox(height: 12),

                if (lots.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: EmptyStateWidget(
                      icon: Icons.search_off,
                      title: 'No Eligible Parking Found',
                      message:
                          'No ${provider.selectedVehicleType} parking available matching your criteria in ${provider.selectedVehicleType == 'Truck'
                              ? 'Islamabad'
                              : provider.selectedVehicleType == 'Rickshaw' || provider.selectedVehicleType == 'Other'
                              ? 'Rawalpindi'
                              : 'selected filters'}.',
                    ),
                  )
                else
                  ...lots.map(
                    (lot) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: ParkingCard(
                        parkingLot: lot,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ParkingDetailsScreen(parkingLot: lot),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
