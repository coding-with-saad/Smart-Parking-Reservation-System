import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/validators.dart';
import '../../models/booking.dart';
import '../../models/parking_lot.dart';
import '../../models/parking_slot.dart';
import '../../providers/booking_provider.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/parking_slot_widget.dart';
import '../../widgets/vehicle_type_selector.dart';
import '../bookings/booking_confirmation_screen.dart';

class SlotSelectionScreen extends StatefulWidget {
  final ParkingLot parkingLot;

  const SlotSelectionScreen({super.key, required this.parkingLot});

  @override
  State<SlotSelectionScreen> createState() => _SlotSelectionScreenState();
}

class _SlotSelectionScreenState extends State<SlotSelectionScreen> {
  late List<ParkingSlot> _slots;

  ParkingSlot? _selectedSlot;
  DateTime _bookingDate = DateTime.now();
  TimeOfDay _startTime = TimeOfDay.now();
  late TimeOfDay _endTime;

  final TextEditingController _vehicleController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final now = TimeOfDay.now();
    _endTime = TimeOfDay(hour: (now.hour + 1) % 24, minute: now.minute);

    _slots = [];
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<BookingProvider>().loadBookings();
      if (mounted) _generateSlots();
    });
  }

  bool _sameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  DateTime _dateTime(TimeOfDay time) {
    return DateTime(
      _bookingDate.year,
      _bookingDate.month,
      _bookingDate.day,
      time.hour,
      time.minute,
    );
  }

  bool _isBooked(String slotId) {
    final start = _dateTime(_startTime);
    final end = _dateTime(_endTime);

    if (!end.isAfter(start)) return false;

    final bookings = context.read<BookingProvider>().bookings;

    return bookings.any((booking) {
      if (booking.parkingLotId != widget.parkingLot.id ||
          booking.slotId != slotId ||
          !_sameDate(booking.bookingDate, _bookingDate)) {
        return false;
      }

      if (booking.status == BookingStatus.cancelled ||
          booking.status == BookingStatus.completed) {
        return false;
      }

      return start.isBefore(booking.endTime) && end.isAfter(booking.startTime);
    });
  }

  void _generateSlots() {
    final lot = widget.parkingLot;

    final slots = List.generate(lot.totalSlots, (index) {
      final id = '${lot.id}-slot-${index + 1}';

      final availableByDemo = index < lot.availableSlots;
      final booked = _isBooked(id);

      return ParkingSlot(
        id: id,
        parkingLotId: lot.id,
        slotNumber: 'A${index + 1}',
        status: !availableByDemo || booked
            ? ParkingSlotStatus.occupied
            : ParkingSlotStatus.available,
        hourlyRate: lot.hourlyRate,
      );
    });

    setState(() {
      _slots = slots;

      if (_selectedSlot != null) {
        final updated = slots.where((slot) => slot.id == _selectedSlot!.id);

        if (updated.isEmpty || !updated.first.isAvailable) {
          _selectedSlot = null;
        } else {
          _selectedSlot = updated.first;
        }
      }
    });
  }

  double get _totalAmount {
    final start = _startTime.hour * 60 + _startTime.minute;
    final end = _endTime.hour * 60 + _endTime.minute;

    if (end <= start) return 0;

    return ((end - start) / 60) * widget.parkingLot.hourlyRate;
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _bookingDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );

    if (selected != null && mounted) {
      setState(() {
        _bookingDate = selected;
        _selectedSlot = null;
      });
      _generateSlots();
    }
  }

  Future<void> _selectStartTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _startTime,
    );

    if (selected != null && mounted) {
      setState(() {
        _startTime = selected;
        _selectedSlot = null;
      });
      _generateSlots();
    }
  }

  Future<void> _selectEndTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _endTime,
    );

    if (selected != null && mounted) {
      setState(() {
        _endTime = selected;
        _selectedSlot = null;
      });
      _generateSlots();
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _continueToConfirmation() {
    final selectedVehicle = context.read<ParkingProvider>().selectedVehicleType;

    if (!widget.parkingLot.isVehicleTypeAllowed(selectedVehicle)) {
      _showMessage(
        '$selectedVehicle parking is not permitted in ${widget.parkingLot.city}.',
      );
      return;
    }

    if (_selectedSlot == null) {
      _showMessage('Please select an available parking slot.');
      return;
    }

    final vehicleError = Validators.validateVehicleNumber(
      _vehicleController.text,
    );

    if (vehicleError != null) {
      _showMessage(vehicleError);
      return;
    }

    final start = _dateTime(_startTime);
    final end = _dateTime(_endTime);

    if (!end.isAfter(start)) {
      _showMessage('End time must be later than start time.');
      return;
    }

    if (_isBooked(_selectedSlot!.id)) {
      _showMessage('This slot is already booked for this time.');
      _generateSlots();
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(
          parkingLot: widget.parkingLot,
          parkingSlot: _selectedSlot!,
          vehicleNumber: _vehicleController.text.trim().toUpperCase(),
          bookingDate: _bookingDate,
          startTime: start,
          endTime: end,
          totalAmount: _totalAmount,
        ),
      ),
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
      appBar: AppBar(title: const Text('Select Parking Slot')),
      body: Consumer<BookingProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && _slots.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.parkingLot.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text('${widget.parkingLot.address}, ${widget.parkingLot.city}'),
                const SizedBox(height: 16),
                const Text(
                  'Vehicle Type',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const VehicleTypeSelector(),
                const SizedBox(height: 20),
                const Text(
                  'Choose Your Slot',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                if (_slots.isEmpty)
                  const Center(child: CircularProgressIndicator())
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _slots.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemBuilder: (context, index) {
                      final slot = _slots[index];

                      return ParkingSlotWidget(
                        slotNumber: slot.slotNumber,
                        status: slot.status,
                        isSelected: _selectedSlot?.id == slot.id,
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
                const SizedBox(height: 20),
                const Text(
                  'Booking Details',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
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
                  title: const Text('Start Time'),
                  subtitle: Text(_startTime.format(context)),
                  trailing: TextButton(
                    onPressed: _selectStartTime,
                    child: const Text('Change'),
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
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
                    hintText: 'e.g. ABC-123 or LEB-1234',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Total Amount: Rs. ${_totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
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
          );
        },
      ),
    );
  }
}
