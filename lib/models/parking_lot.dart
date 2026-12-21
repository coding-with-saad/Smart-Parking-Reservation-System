class ParkingLot {
  final String id;
  final String name;
  final String address;
  final String city;
  final double latitude;
  final double longitude;
  final double hourlyRate;
  final int totalSlots;
  final int availableSlots;
  final String imageUrl;
  final double rating;
  final String description;
  final List<String> amenities;
  final bool isOpen;

  const ParkingLot({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.hourlyRate,
    required this.totalSlots,
    required this.availableSlots,
    this.imageUrl = '',
    this.rating = 0.0,
    this.description = '',
    this.amenities = const [],
    this.isOpen = true,
  });

  // Convert API JSON response into ParkingLot object
  factory ParkingLot.fromJson(Map<String, dynamic> json) {
    return ParkingLot(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown Parking',
      address: json['address']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      hourlyRate: (json['hourlyRate'] as num?)?.toDouble() ?? 0.0,
      totalSlots: (json['totalSlots'] as num?)?.toInt() ?? 0,
      availableSlots: (json['availableSlots'] as num?)?.toInt() ?? 0,
      imageUrl: json['imageUrl']?.toString() ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? '',
      amenities: json['amenities'] is List
          ? List<String>.from(
              (json['amenities'] as List).map((item) => item.toString()),
            )
          : const [],
      isOpen: json['isOpen'] as bool? ?? true,
    );
  }

  // Convert ParkingLot object into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'hourlyRate': hourlyRate,
      'totalSlots': totalSlots,
      'availableSlots': availableSlots,
      'imageUrl': imageUrl,
      'rating': rating,
      'description': description,
      'amenities': amenities,
      'isOpen': isOpen,
    };
  }

  // Check parking availability
  bool get hasAvailableSlots => availableSlots > 0;

  // Calculate occupancy percentage
  double get occupancyPercentage {
    if (totalSlots <= 0) return 0;

    final occupiedSlots = totalSlots - availableSlots;
    return (occupiedSlots / totalSlots).clamp(0.0, 1.0);
  }

  // Check vehicle type eligibility based on parking city rules
  bool isVehicleTypeAllowed(String vehicleType) {
    final c = city.trim().toLowerCase();
    final v = vehicleType.trim().toLowerCase();

    if (c.contains('islamabad')) {
      // Islamabad: Only Bike and Car allowed
      return v == 'bike' || v == 'car';
    } else if (c.contains('rawalpindi')) {
      // Rawalpindi: Bike, Car, and Truck allowed
      return v == 'bike' || v == 'car' || v == 'truck';
    }

    return true;
  }
}
