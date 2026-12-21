
import 'package:flutter/material.dart';

import '../../models/parking_lot.dart';
import '../../models/parking_slot.dart';
import '../../widgets/parking_slot_widget.dart';
import '../bookings/booking_confirmation_screen.dart';

class SlotSelectionScreen extends StatefulWidget {
  final ParkingLot parkingLot;

  const SlotSelectionScreen({
    super.key,
    required this.parkingLot,
  });

  @override
  State<SlotSelectionScreen> createState() =>
      _SlotSelectionScreenState();
}

class _SlotSelectionScreenState extends State<SlotSelectionScreen> {
  late List<ParkingSlot> _slots;

  ParkingSlot? _selectedSlot;
  DateTime _bookingDate = DateTime.now();
  TimeOfDay _startTime = TimeOfDay.now();
  late TimeOfDay _endTime;

  final TextEditingController _vehicleController =
  TextEditingController();

  @override
  void initState() {
    super.initState();

    final now = TimeOfDay.now();
    final nextHour = (now.hour + 1) % 24;

    _endTime = TimeOfDay(
      hour: nextHour,
      minute: now.minute,
    );

    _generateSlots();
  }

  void _generateSlots() {
    final total = widget.parkingLot.totalSlots;
    final available = widget.parkingLot.availableSlots;

    _slots = List.generate(total, (index) {
      final isAvailable = index < available;

      return ParkingSlot(
        id: '${widget.parkingLot.id}-slot-${index + 1}',
        parkingLotId: widget.parkingLot.id,
        slotNumber: 'A${index + 1}',
        status: isAvailable
            ? ParkingSlotStatus.available
            : ParkingSlotStatus.occupied,
        hourlyRate: widget.parkingLot.hourlyRate,
      );
    });
  }

  double get _totalAmount {
    final startMinutes =
        _startTime.hour * 60 + _startTime.minute;
    final endMinutes =
        _endTime.hour * 60 + _endTime.minute;

    if (endMinutes <= startMinutes) return 0;

    final duration = (endMinutes - startMinutes) / 60;

    return duration * widget.parkingLot.hourlyRate;
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _bookingDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(days: 30),
      ),
    );

    if (selected != null) {
      setState(() {
        _bookingDate = selected;
      });
    }
  }

  Future<void> _selectStartTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _startTime,
    );

    if (selected != null) {
      setState(() {
        _startTime = selected;
      });
    }
  }

  Future<void> _selectEndTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _endTime,
    );

    if (selected != null) {
      setState(() {
        _endTime = selected;
      });
    }
  }

  void _continueToConfirmation() {
    if (_selectedSlot == null) {
      _showMessage('Please select a parking slot.');
      return;
    }

    if (_vehicleController.text.trim().isEmpty) {
      _showMessage('Please enter your vehicle number.');
      return;
    }

    final startMinutes =
        _startTime.hour * 60 + _startTime.minute;
    final endMinutes =
        _endTime.hour * 60 + _endTime.minute;

    if (endMinutes <= startMinutes) {
      _showMessage('End time must be later than start time.');
      return;
    }

    final bookingDate = DateTime(
      _bookingDate.year,
      _bookingDate.month,
      _bookingDate.day,
    );

    final startDateTime = bookingDate.add(
      Duration(minutes: startMinutes),
    );

    final endDateTime = bookingDate.add(
      Duration(minutes: endMinutes),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(
          parkingLot: widget.parkingLot,
          parkingSlot: _selectedSlot!,
          vehicleNumber: _vehicleController.text.trim(),
          bookingDate: bookingDate,
          startTime: startDateTime,
          endTime: endDateTime,
          totalAmount: _totalAmount,
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _vehicleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Parking Slot'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.parkingLot.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(widget.parkingLot.address),
            const SizedBox(height: 20),

            const Text(
              'Choose Your Slot',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _slots.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final slot = _slots[index];
                final isSelected =
                    _selectedSlot?.id == slot.id;

                return ParkingSlotWidget(
                  slotNumber: slot.slotNumber,
                  status: slot.status,
                  isSelected: isSelected,
                  onTap: () {
                    setState(() {
                      _selectedSlot = slot;
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 20),
            const Text(
              'Booking Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_month),
              title: const Text('Booking Date'),
              subtitle: Text(
                '${_bookingDate.day}/${_bookingDate.month}/${_bookingDate.year}',
              ),
              trailing: TextButton(
                onPressed: _selectDate,
                child: const Text('Change'),
              ),
            ),

            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.access_time),
              title: const Text('Start Time'),
              subtitle: Text(_startTime.format(context)),
              trailing: TextButton(
                onPressed: _selectStartTime,
                child: const Text('Change'),
              ),
            ),

            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.schedule),
              title: const Text('End Time'),
              subtitle: Text(_endTime.format(context)),
              trailing: TextButton(
                onPressed: _selectEndTime,
                child: const Text('Change'),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _vehicleController,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Vehicle Number',
                hintText: 'e.g. ABC-123',
                prefixIcon: Icon(Icons.directions_car),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Estimated Total',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Rs. ${_totalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _continueToConfirmation,
                child: const Text('Continue to Confirmation'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
