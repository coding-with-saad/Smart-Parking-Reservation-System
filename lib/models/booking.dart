enum BookingStatus { upcoming, active, completed, cancelled }

class Booking {
  final String id;
  final String userId;
  final String parkingLotId;
  final String parkingLotName;
  final String parkingAddress;
  final String slotId;
  final String slotNumber;
  final String vehicleNumber;
  final DateTime bookingDate;
  final DateTime startTime;
  final DateTime endTime;
  final double totalAmount;
  final BookingStatus storedStatus;
  final DateTime createdAt;

  const Booking({
    required this.id,
    required this.userId,
    required this.parkingLotId,
    required this.parkingLotName,
    required this.parkingAddress,
    required this.slotId,
    required this.slotNumber,
    required this.vehicleNumber,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
    required this.totalAmount,
    BookingStatus status = BookingStatus.upcoming,
    required this.createdAt,
  }) : storedStatus = status;

  /// Dynamically computes the real-time status based on current time.
  BookingStatus get status {
    if (storedStatus == BookingStatus.cancelled) {
      return BookingStatus.cancelled;
    }

    final now = DateTime.now();

    if (now.isAfter(endTime)) {
      return BookingStatus.completed;
    } else if (now.isBefore(startTime)) {
      return BookingStatus.upcoming;
    } else {
      return BookingStatus.active;
    }
  }

  // Convert JSON into Booking object
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      parkingLotId: json['parkingLotId']?.toString() ?? '',
      parkingLotName: json['parkingLotName']?.toString() ?? '',
      parkingAddress: json['parkingAddress']?.toString() ?? '',
      slotId: json['slotId']?.toString() ?? '',
      slotNumber: json['slotNumber']?.toString() ?? '',
      vehicleNumber: json['vehicleNumber']?.toString() ?? '',
      bookingDate:
          DateTime.tryParse(json['bookingDate']?.toString() ?? '') ??
          DateTime.now(),
      startTime:
          DateTime.tryParse(json['startTime']?.toString() ?? '') ??
          DateTime.now(),
      endTime:
          DateTime.tryParse(json['endTime']?.toString() ?? '') ??
          DateTime.now(),
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      status: _parseStatus(json['status']?.toString()),
      createdAt:
          DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  // Convert Booking object into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'parkingLotId': parkingLotId,
      'parkingLotName': parkingLotName,
      'parkingAddress': parkingAddress,
      'slotId': slotId,
      'slotNumber': slotNumber,
      'vehicleNumber': vehicleNumber,
      'bookingDate': bookingDate.toIso8601String(),
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'totalAmount': totalAmount,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Parse booking status
  static BookingStatus _parseStatus(String? value) {
    switch (value?.toLowerCase()) {
      case 'active':
        return BookingStatus.active;

      case 'completed':
        return BookingStatus.completed;

      case 'cancelled':
        return BookingStatus.cancelled;

      default:
        return BookingStatus.upcoming;
    }
  }

  // Calculate booking duration
  double get durationInHours {
    return endTime.difference(startTime).inMinutes / 60.0;
  }

  // Check whether booking can be cancelled
  bool get canBeCancelled {
    return status == BookingStatus.upcoming || status == BookingStatus.active;
  }

  // Create an updated copy of the booking
  Booking copyWith({
    String? id,
    String? userId,
    String? parkingLotId,
    String? parkingLotName,
    String? parkingAddress,
    String? slotId,
    String? slotNumber,
    String? vehicleNumber,
    DateTime? bookingDate,
    DateTime? startTime,
    DateTime? endTime,
    double? totalAmount,
    BookingStatus? status,
    DateTime? createdAt,
  }) {
    return Booking(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      parkingLotId: parkingLotId ?? this.parkingLotId,
      parkingLotName: parkingLotName ?? this.parkingLotName,
      parkingAddress: parkingAddress ?? this.parkingAddress,
      slotId: slotId ?? this.slotId,
      slotNumber: slotNumber ?? this.slotNumber,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      bookingDate: bookingDate ?? this.bookingDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.storedStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
