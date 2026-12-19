
enum ParkingSlotStatus {
  available,
  occupied,
  reserved,
  maintenance,
}

class ParkingSlot {
  final String id;
  final String parkingLotId;
  final String slotNumber;
  final String floor;
  final ParkingSlotStatus status;
  final String vehicleType;
  final double hourlyRate;

  const ParkingSlot({
    required this.id,
    required this.parkingLotId,
    required this.slotNumber,
    this.floor = 'Ground Floor',
    this.status = ParkingSlotStatus.available,
    this.vehicleType = 'Car',
    this.hourlyRate = 0.0,
  });

  // Convert JSON into ParkingSlot object
  factory ParkingSlot.fromJson(Map<String, dynamic> json) {
    return ParkingSlot(
      id: json['id']?.toString() ?? '',
      parkingLotId: json['parkingLotId']?.toString() ?? '',
      slotNumber: json['slotNumber']?.toString() ?? '',
      floor: json['floor']?.toString() ?? 'Ground Floor',
      status: _parseStatus(json['status']?.toString()),
      vehicleType: json['vehicleType']?.toString() ?? 'Car',
      hourlyRate: (json['hourlyRate'] as num?)?.toDouble() ?? 0.0,
    );
  }

  // Convert ParkingSlot object into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parkingLotId': parkingLotId,
      'slotNumber': slotNumber,
      'floor': floor,
      'status': status.name,
      'vehicleType': vehicleType,
      'hourlyRate': hourlyRate,
    };
  }

  // Convert API status string into enum
  static ParkingSlotStatus _parseStatus(String? value) {
    switch (value?.toLowerCase()) {
      case 'occupied':
        return ParkingSlotStatus.occupied;

      case 'reserved':
        return ParkingSlotStatus.reserved;

      case 'maintenance':
        return ParkingSlotStatus.maintenance;

      default:
        return ParkingSlotStatus.available;
    }
  }

  bool get isAvailable => status == ParkingSlotStatus.available;
}
