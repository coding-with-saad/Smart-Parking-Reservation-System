
import 'package:flutter/material.dart';

void main() {
  runApp(const SmartParkApp());
}

const Color navy = Color(0xFF142D4E);
const Color teal = Color(0xFF087E8B);
const Color bg = Color(0xFFF4F7FA);

class ParkingLot {
  final String name;
  final String address;
  final int available;
  final int total;
  final double price;
  final double distance;
  final IconData icon;

  const ParkingLot({
    required this.name,
    required this.address,
    required this.available,
    required this.total,
    required this.price,
    required this.distance,
    required this.icon,
  });
}

class Booking {
  final String lot;
  final String slot;
  final double price;
  final String date;

  Booking({
    required this.lot,
    required this.slot,
    required this.price,
    required this.date,
  });
}

const List<ParkingLot> parkingLots = [
  ParkingLot(
    name: 'City Center Parking',
    address: 'Main Commercial Market',
    available: 12,
    total: 40,
    price: 100,
    distance: 0.5,
    icon: Icons.location_city,
  ),
  ParkingLot(
    name: 'Mall Plaza Parking',
    address: 'Shopping District',
    available: 8,
    total: 30,
    price: 150,
    distance: 1.2,
    icon: Icons.local_mall,
  ),
  ParkingLot(
    name: 'Airport Parking',
    address: 'Airport Road',
    available: 20,
    total: 60,
    price: 200,
    distance: 3.5,
    icon: Icons.flight,
  ),
  ParkingLot(
    name: 'Business Tower',
    address: 'Business Avenue',
    available: 5,
    total: 25,
    price: 120,
    distance: 2.0,
    icon: Icons.business,
  ),
];

class SmartParkApp extends StatelessWidget {
  const SmartParkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartPark',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: teal,
          primary: teal,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: navy,
          elevation: 0,
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;
  final List<Booking> bookings = [];

  void addBooking(Booking booking) {
    setState(() => bookings.add(booking));
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onSelect: openParking),
      ExploreScreen(onSelect: openParking),
      BookingsScreen(bookings: bookings),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        backgroundColor: Colors.white,
        indicatorColor: teal.withValues(alpha: 0.13),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void openParking(ParkingLot lot) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ParkingDetailsScreen(
          lot: lot,
          onBook: (booking) {
            addBooking(booking);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Parking reserved successfully!'),
                backgroundColor: teal,
              ),
            );
          },
        ),
      ),
    );
  }
}

// HOME DASHBOARD

class HomeScreen extends StatelessWidget {
  final Function(ParkingLot) onSelect;

  const HomeScreen({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFFDCEEF0),
                child: Icon(Icons.local_parking, color: teal, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome back!',
                        style: TextStyle(color: Colors.grey)),
                    Text('SmartPark User',
                        style: TextStyle(
                          color: navy,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No new notifications')),
                  );
                },
                icon: const Icon(Icons.notifications_none, color: navy),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, teal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('PARK SMART, SAVE TIME',
                    style: TextStyle(
                      color: Colors.white70,
                      letterSpacing: 1.2,
                      fontSize: 11,
                    )),
                const SizedBox(height: 12),
                const Text(
                  'Find Your Perfect\nParking Space',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    height: 1.3,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: navy,
                  ),
                  onPressed: () => onSelect(parkingLots[0]),
                  icon: const Icon(Icons.search),
                  label: const Text('Find Parking'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Row(
            children: [
              Expanded(
                child: _statCard(
                  'Parking Areas',
                  '04',
                  Icons.local_parking,
                  const Color(0xFFE0F2F1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                  'Available Slots',
                  '45',
                  Icons.check_circle_outline,
                  const Color(0xFFE5F0FF),
                ),
              ),
            ],
          ),

          const SizedBox(height: 27),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Nearby Parking',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  )),
              TextButton(
                onPressed: () => onSelect(parkingLots[0]),
                child: const Text('View all'),
              ),
            ],
          ),

          ...parkingLots.take(3).map(
                (lot) => ParkingCard(lot: lot, onTap: () => onSelect(lot)),
              ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(icon, color: teal),
          ),
          const SizedBox(height: 12),
          Text(value,
              style: const TextStyle(
                  fontSize: 23, fontWeight: FontWeight.bold, color: navy)),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

// PARKING CARD

class ParkingCard extends StatelessWidget {
  final ParkingLot lot;
  final VoidCallback onTap;

  const ParkingCard({super.key, required this.lot, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                height: 65,
                width: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F2F3),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(lot.icon, size: 32, color: teal),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lot.name,
                        style: const TextStyle(
                          color: navy,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        )),
                    const SizedBox(height: 5),
                    Text(lot.address,
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 6),
                    Text('${lot.available} slots available',
                        style: const TextStyle(
                            color: teal,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                  ],
                ),
              ),
              Column(
                children: [
                  Text('Rs. ${lot.price.toInt()}',
                      style: const TextStyle(
                          color: navy, fontWeight: FontWeight.bold)),
                  const Text('/hour',
                      style: TextStyle(color: Colors.grey, fontSize: 11)),
                  const Icon(Icons.arrow_forward_ios,
                      size: 14, color: teal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// EXPLORE SCREEN

class ExploreScreen extends StatelessWidget {
  final Function(ParkingLot) onSelect;

  const ExploreScreen({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Explore Parking',
              style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 8),
          const Text('Find available parking spaces near you.',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          ...parkingLots.map(
            (lot) => ParkingCard(lot: lot, onTap: () => onSelect(lot)),
          ),
        ],
      ),
    );
  }
}

// PARKING DETAILS AND SLOT SELECTION

class ParkingDetailsScreen extends StatefulWidget {
  final ParkingLot lot;
  final Function(Booking) onBook;

  const ParkingDetailsScreen({
    super.key,
    required this.lot,
    required this.onBook,
  });

  @override
  State<ParkingDetailsScreen> createState() => _ParkingDetailsScreenState();
}

class _ParkingDetailsScreenState extends State<ParkingDetailsScreen> {
  int selectedSlot = -1;

  final List<bool> occupied = [
    false, true, false, false,
    true, false, false, true,
    false, false, true, false,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parking Details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: navy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(widget.lot.icon, size: 45, color: Colors.white),
                const SizedBox(height: 15),
                Text(widget.lot.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(widget.lot.address,
                    style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 12),
                Text('Rs. ${widget.lot.price.toInt()} / hour',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Select Your Parking Slot',
              style: TextStyle(
                  fontSize: 19, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 15),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _Legend(color: teal, label: 'Available'),
              _Legend(color: Colors.red, label: 'Occupied'),
              _Legend(color: Colors.orange, label: 'Selected'),
            ],
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 12,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.25,
            ),
            itemBuilder: (context, index) {
              final isOccupied = occupied[index];
              final isSelected = selectedSlot == index;

              return InkWell(
                onTap: isOccupied
                    ? null
                    : () => setState(() => selectedSlot = index),
                child: Container(
                  decoration: BoxDecoration(
                    color: isOccupied
                        ? Colors.red.shade100
                        : isSelected
                            ? Colors.orange.shade100
                            : Colors.teal.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isOccupied
                          ? Colors.red
                          : isSelected
                              ? Colors.orange
                              : teal,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.directions_car,
                        color: isOccupied
                            ? Colors.red
                            : isSelected
                                ? Colors.orange
                                : teal,
                      ),
                      const SizedBox(height: 4),
                      Text('A${index + 1}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 22),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: teal,
              minimumSize: const Size(double.infinity, 52),
            ),
            onPressed: selectedSlot == -1
                ? null
                : () {
                    widget.onBook(
                      Booking(
                        lot: widget.lot.name,
                        slot: 'A${selectedSlot + 1}',
                        price: widget.lot.price,
                        date: DateTime.now().toString().substring(0, 16),
                      ),
                    );
                  },
            child: const Text('Confirm Reservation'),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;

  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 5, backgroundColor: color),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}

// BOOKINGS SCREEN

class BookingsScreen extends StatelessWidget {
  final List<Booking> bookings;

  const BookingsScreen({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('My Bookings',
              style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 20),
          if (bookings.isEmpty)
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(Icons.event_available, size: 65, color: teal),
                  SizedBox(height: 15),
                  Text('No bookings yet',
                      style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: navy)),
                  Text('Your reservations will appear here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          else
            ...bookings.reversed.map(
              (booking) => Card(
                color: Colors.white,
                elevation: 0,
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2F1),
                    child: Icon(Icons.local_parking, color: teal),
                  ),
                  title: Text(booking.lot),
                  subtitle: Text(
                    'Slot: ${booking.slot}\n${booking.date}',
                  ),
                  isThreeLine: true,
                  trailing: Text(
                    'Rs. ${booking.price.toInt()}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: navy),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// PROFILE SCREEN

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('My Profile',
              style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 30),
          const Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFDCEEF0),
              child: Icon(Icons.person, size: 55, color: teal),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('SmartPark User',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: navy)),
          ),
          const Center(
            child: Text('user@smartpark.com',
                style: TextStyle(color: Colors.grey)),
          ),
          const SizedBox(height: 30),
          _profileTile(Icons.person_outline, 'Personal Information'),
          _profileTile(Icons.history, 'Parking History'),
          _profileTile(Icons.payment, 'Payment Methods'),
          _profileTile(Icons.help_outline, 'Help & Support'),
          _profileTile(Icons.settings_outlined, 'Settings'),
          _profileTile(Icons.info_outline, 'About SmartPark'),
        ],
      ),
    );
  }

  Widget _profileTile(IconData icon, String title) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        leading: Icon(icon, color: teal),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: () {},
      ),
    );
  }
}
