
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/booking.dart';
import '../../providers/booking_provider.dart';
import '../../widgets/booking_card.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<BookingProvider>().loadBookings();
      }
    });
  }

  List<Booking> _getBookings(BookingProvider provider) {
    switch (_selectedTab) {
      case 0:
        return provider.upcomingBookings;
      case 1:
        return provider.activeBookings;
      case 2:
        return provider.completedBookings;
      case 3:
        return provider.bookings
            .where((booking) =>
        booking.status == BookingStatus.cancelled)
            .toList();
      default:
        return provider.bookings;
    }
  }

  Future<void> _cancelBooking(
      BuildContext context,
      Booking booking,
      ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Cancel Booking?'),
          content: const Text(
            'Are you sure you want to cancel this parking booking?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Keep Booking'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Cancel Booking'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await context.read<BookingProvider>().cancelBooking(booking.id);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking cancelled successfully.'),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to cancel booking: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Bookings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Consumer<BookingProvider>(
        builder: (context, provider, child) {
          final bookings = _getBookings(provider);

          if (provider.isLoading && provider.bookings.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    _tabButton('Upcoming', 0),
                    _tabButton('Active', 1),
                    _tabButton('Completed', 2),
                    _tabButton('Cancelled', 3),
                  ],
                ),
              ),

              Expanded(
                child: bookings.isEmpty
                    ? _emptyBookings()
                    : RefreshIndicator(
                  onRefresh: provider.loadBookings,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: bookings.length,
                    itemBuilder: (context, index) {
                      final booking = bookings[index];

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 12,
                        ),
                        child: Column(
                          children: [
                            BookingCard(booking: booking),
                            if (booking.canBeCancelled)
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: () {
                                    _cancelBooking(
                                      context,
                                      booking,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.cancel_outlined,
                                    color: Colors.red,
                                  ),
                                  label: const Text(
                                    'Cancel Booking',
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                          ],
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

  Widget _tabButton(String title, int index) {
    final selected = _selectedTab == index;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(title),
        selected: selected,
        onSelected: (_) {
          setState(() {
            _selectedTab = index;
          });
        },
      ),
    );
  }

  Widget _emptyBookings() {
    final messages = [
      'You have no upcoming bookings.',
      'You have no active bookings.',
      'You have no completed bookings.',
      'You have no cancelled bookings.',
    ];

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.calendar_month_outlined,
              size: 65,
              color: Colors.grey,
            ),
            const SizedBox(height: 15),
            Text(
              messages[_selectedTab],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
