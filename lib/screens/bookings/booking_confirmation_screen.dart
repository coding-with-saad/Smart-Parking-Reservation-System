import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../models/booking.dart';
import '../../models/parking_lot.dart';
import '../../models/parking_slot.dart';
import '../../providers/auth_provider.dart';
import '../../providers/booking_provider.dart';
import '../../providers/parking_provider.dart';

class BookingConfirmationScreen extends StatefulWidget {
  final ParkingLot parkingLot;
  final ParkingSlot parkingSlot;
  final String vehicleNumber;
  final DateTime bookingDate;
  final DateTime startTime;
  final DateTime endTime;
  final double totalAmount;

  const BookingConfirmationScreen({
    super.key,
    required this.parkingLot,
    required this.parkingSlot,
    required this.vehicleNumber,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
    required this.totalAmount,
  });

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  bool _isSaving = false;

  Future<void> _confirmBooking() async {
    if (_isSaving) return;

    final user = context.read<AuthProvider>().user;

    if (user == null) {
      _showMessage('Please login before confirming your booking.');
      return;
    }

    final selectedVehicle = context.read<ParkingProvider>().selectedVehicleType;

    if (!widget.parkingLot.isVehicleTypeAllowed(selectedVehicle)) {
      _showMessage(
        'Booking failed: $selectedVehicle parking is not permitted in ${widget.parkingLot.city}.',
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final booking = Booking(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        userId: user.id,
        parkingLotId: widget.parkingLot.id,
        parkingLotName: widget.parkingLot.name,
        parkingAddress: widget.parkingLot.address,
        slotId: widget.parkingSlot.id,
        slotNumber: widget.parkingSlot.slotNumber,
        vehicleNumber: widget.vehicleNumber,
        bookingDate: widget.bookingDate,
        startTime: widget.startTime,
        endTime: widget.endTime,
        totalAmount: widget.totalAmount,
        status: BookingStatus.upcoming,
        createdAt: DateTime.now(),
      );

      final success = await context.read<BookingProvider>().addBooking(booking);

      if (!mounted) return;

      if (success) {
        await _showSuccessDialog();
      } else {
        _showMessage(
          context.read<BookingProvider>().errorMessage ??
              'Unable to save booking.',
        );
      }
    } catch (e) {
      if (!mounted) return;
      _showMessage('Booking failed: $e');
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _showSuccessDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.check_circle, color: Colors.green, size: 55),
          title: const Text('Booking Confirmed!'),
          content: const Text(
            'Your parking booking has been saved successfully.',
            textAlign: TextAlign.center,
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(title)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedVehicle = context
        .watch<ParkingProvider>()
        .selectedVehicleType;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Confirmation')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.local_parking, size: 65, color: Colors.green),
          const SizedBox(height: 12),
          const Text(
            'Review Your Booking',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Please check your booking details before confirming.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 25),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.parkingLot.name,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(widget.parkingLot.address),
                  const Divider(height: 25),
                  _detailRow('Vehicle Type', selectedVehicle),
                  _detailRow('Parking Slot', widget.parkingSlot.slotNumber),
                  _detailRow('Floor', widget.parkingSlot.floor),
                  _detailRow('Vehicle Number', widget.vehicleNumber),
                  _detailRow(
                    'Booking Date',
                    DateFormat('dd MMM yyyy').format(widget.bookingDate),
                  ),
                  _detailRow(
                    'Start Time',
                    DateFormat('hh:mm a').format(widget.startTime),
                  ),
                  _detailRow(
                    'End Time',
                    DateFormat('hh:mm a').format(widget.endTime),
                  ),
                  const Divider(height: 25),
                  _detailRow(
                    'Total Amount',
                    'Rs. ${widget.totalAmount.toStringAsFixed(2)}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _confirmBooking,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isSaving
                  ? const CircularProgressIndicator()
                  : const Text('Confirm Booking'),
            ),
          ),
        ],
      ),
    );
  }
}
