
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/parking_provider.dart';
import '../../widgets/parking_card.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/loading_widget.dart';
import '../parking/parking_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ParkingProvider>().loadParkingLots();
    });
  }

  Future<void> _refreshParking() async {
    await context.read<ParkingProvider>().loadParkingLots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartPark'),
        centerTitle: true,
      ),
      body: Consumer<ParkingProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.parkingLots.isEmpty) {
            return const LoadingWidget(
              message: 'Loading parking locations...',
            );
          }

          if (provider.errorMessage != null &&
              provider.parkingLots.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.wifi_off,
              title: 'Unable to Load Parking',
              message: provider.errorMessage!,
              buttonText: 'Retry',
              onButtonPressed: _refreshParking,
            );
          }

          final parkingLots = provider.availableParkingLots;

          if (parkingLots.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.local_parking,
              title: 'No Parking Available',
              message:
              'There are currently no available parking locations.',
              buttonText: 'Refresh',
              onButtonPressed: _refreshParking,
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshParking,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  'Find Your Parking',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  'Choose a parking location and reserve your slot.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Available Parking',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text('${parkingLots.length} locations'),
                  ],
                ),

                const SizedBox(height: 12),

                ...parkingLots.map(
                      (parkingLot) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: ParkingCard(
                      parkingLot: parkingLot,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ParkingDetailsScreen(
                              parkingLot: parkingLot,
                            ),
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
