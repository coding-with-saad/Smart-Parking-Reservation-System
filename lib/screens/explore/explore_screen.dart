
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/parking_lot.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/parking_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _availableOnly = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ParkingProvider>().loadParkingLots();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Explore Parking',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Consumer<ParkingProvider>(
        builder: (context, provider, child) {
          final List<ParkingLot> source = _availableOnly
              ? provider.availableParkingLots
              : provider.parkingLots;

          final filteredLots = source.where((lot) {
            final query = _searchQuery.toLowerCase();

            return lot.name.toLowerCase().contains(query) ||
                lot.address.toLowerCase().contains(query) ||
                lot.city.toLowerCase().contains(query);
          }).toList();

          if (provider.isLoading && provider.parkingLots.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (provider.errorMessage != null &&
              provider.parkingLots.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 45),
                  const SizedBox(height: 12),
                  Text(provider.errorMessage!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: provider.loadParkingLots,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value.trim();
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by name, address or city',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                      icon: const Icon(Icons.clear),
                    )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Parking Locations',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    FilterChip(
                      label: const Text('Available only'),
                      selected: _availableOnly,
                      onSelected: (value) {
                        setState(() {
                          _availableOnly = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              Expanded(
                child: filteredLots.isEmpty
                    ? const Center(
                  child: Text(
                    'No parking locations found.',
                    textAlign: TextAlign.center,
                  ),
                )
                    : RefreshIndicator(
                  onRefresh: provider.loadParkingLots,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredLots.length,
                    itemBuilder: (context, index) {
                      final parkingLot = filteredLots[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ParkingCard(
                          parkingLot: parkingLot,
                          onTap: () {
                            // Parking details navigation will be connected next.
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
