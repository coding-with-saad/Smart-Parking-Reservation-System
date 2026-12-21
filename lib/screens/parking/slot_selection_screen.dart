
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/parking_lot.dart';
import '../../models/parking_slot.dart';
import '../../widgets/parking_slot_widget.dart';
import 'booking_confirmation_screen.dart';

class SlotSelectionScreen extends StatefulWidget {
  final ParkingLot parkingLot;

  const SlotSelectionScreen({
    super.key,
    required this.parkingLot,
  });

  @override
  State<SlotSelectionScreen> createState() => _SlotSelectionScreenState();
}

class _SlotSelectionScreenState extends State<SlotSelectionScreen> {
  final TextEditingController _vehicleController = TextEditingController();

  ParkingSlot? _selectedSlot;
  DateTime _bookingDate = DateTime.now();
  TimeOfDay _startTime = TimeOfDay.now();
  TimeOfDay _endTime = TimeOfDay.now().replacing(
    hour: (TimeOfDay.now().hour + 1) % 24,
  );

  late final List<ParkingSlot> _slots;

  @override
  void initState() {
    super.initState();

    _slots = List.generate(
      widget.parkingLot.totalSlots,
          (index) {
        final number = index + 1;

        return ParkingSlot(
          id: '${widget.parkingLot.id}-S$number',
          parkingLotId: widget.parkingLot.id,
          slotNumber: 'S$number',
          floor: 'Ground Floor',
          status: number <= widget.parkingLot.availableSlots
              ? ParkingSlotStatus.available
              : ParkingSlotStatus.occupied,
          hourlyRate: widget.parkingLot.hourlyRate,
        );
      },
    );
  }

  @override
  void dispose() {
    _vehicleController.dispose();
    super.dispose();
  }

  double get _totalAmount {
    final start = _startTime.hour * 60 + _startTime.minute;
    var end = _endTime.hour * 60 + _endTime.minute;

    if (end <= start) {
      end += 24 * 60;
    }

    final hours = (end - start) / 60;
    return hours * widget.parkingLot.hourlyRate;
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _bookingDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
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

  void _continueBooking() {
    if (_selectedSlot == null) {
      _showMessage('Please select an available parking slot.');
      return;
    }

    if (_vehicleController.text.trim().isEmpty) {
      _showMessage('Please enter your vehicle number.');
      return;
    }

    final startMinutes = _startTime.hour * 60 + _startTime.minute;
    final endMinutes = _endTime.hour * 60 + _endTime.minute;

    if (endMinutes <= startMinutes) {
      _showMessage('End time must be later than start time.');
      return;
    }

    final start = DateTime(
      _bookingDate.year,
      _bookingDate.month,
      _bookingDate.day,
      _startTime.hour,
      _startTime.minute,
    );

    final end = DateTime(
      _bookingDate.year,
      _bookingDate.month,
      _bookingDate.day,
      _endTime.hour,
      _endTime.minute,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(
          parkingLot: widget.parkingLot,
          parkingSlot: _selectedSlot!,
          vehicleNumber: _vehicleController.text.trim(),
          bookingDate: _bookingDate,
          startTime: start,
          endTime: end,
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Parking Slot'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            widget.parkingLot.name,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(widget.parkingLot.address),

          const SizedBox(height: 20),

          const Text(
            'Select Your Slot',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _legend(Colors.green, 'Available'),
              _legend(Colors.red, 'Occupied'),
              _legend(Colors.orange, 'Reserved'),
              _legend(Colors.grey, 'Maintenance'),
            ],
          ),

          const SizedBox(height: 18),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemCount: _slots.length,
            itemBuilder: (context, index) {
              final slot = _slots[index];

              final status = _selectedSlot?.id == slot.id
                  ? ParkingSlotStatus.selected
                  : slot.status;

              return ParkingSlotWidget(
                slotNumber: slot.slotNumber,
                status: status,
                onTap: slot.isAvailable
                    ? () {
                  setState(() {
                    _selectedSlot = slot;
                  });
                }
                    : null,
              );
            },
          ),

          const SizedBox(height: 24),

          const Text(
            'Booking Information',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_today),
            title: const Text('Booking Date'),
            subtitle: Text(
              DateFormat('dd MMM yyyy').format(_bookingDate),
            ),
            trailing: const Icon(Icons.edit_calendar),
            onTap: _selectDate,
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.access_time),
            title: const Text('Start Time'),
            subtitle: Text(_startTime.format(context)),
            trailing: const Icon(Icons.edit),
            onTap: _selectStartTime,
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.timer_outlined),
            title: const Text('End Time'),
            subtitle: Text(_endTime.format(context)),
            trailing: const Icon(Icons.edit),
            onTap: _selectEndTime,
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
              child: Column(
                children: [
                  _summaryRow(
                    'Selected Slot',
                    _selectedSlot?.slotNumber ?? 'Not selected',
                  ),
                  const SizedBox(height: 10),
                  _summaryRow(
                    'Hourly Rate',
                    'Rs. ${widget.parkingLot.hourlyRate.toStringAsFixed(0)}',
                  ),
                  const Divider(height: 24),
                  _summaryRow(
                    'Estimated Total',
                    'Rs. ${_totalAmount.toStringAsFixed(2)}',
                    bold: true,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _continueBooking,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text('Continue to Confirmation'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _legend(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 6, backgroundColor: color),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _summaryRow(
      String title,
      String value, {
        bool bold = false,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(
          value,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
