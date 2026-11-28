import 'package:flutter/material.dart';

import 'validators.dart';
import 'room_type.dart';
import 'room_list_page.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? _checkIn;
  double _guests = 2;
  RoomPreference _room = RoomPreference.double;

  bool _breakfast = false;
  bool _accepted = false;

  String? _dateError;
  String? _policyError;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  // Select check-in date
  Future<void> _pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: _checkIn ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );

    if (!mounted || picked == null) return;

    setState(() {
      _checkIn = picked;
      _dateError = null;
    });
  }

  // Validate and submit booking
  void _submit() {
    final formIsValid = _formKey.currentState!.validate();

    final dateError = validateCheckIn(_checkIn);
    final policyError = validateAgreement(_accepted);

    setState(() {
      _dateError = dateError;
      _policyError = policyError;
    });

    if (!formIsValid || dateError != null || policyError != null) {
      return;
    }

    final guest = _nameController.text.trim();

    final checkInText = MaterialLocalizations.of(context)
        .formatShortDate(_checkIn!);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Booking saved for $guest')));

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => RoomListPage(
          preferred: _room,
          guests: _guests.round(),
          checkIn: checkInText,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final errorStyle = TextStyle(
      color: Theme.of(context).colorScheme.error,
      fontSize: 12,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Book a Room')),

      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              // =====================================
              // STEP 14: WELCOME BANNER
              // ANIMATION 1: FADE-IN
              // =====================================

              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 800),

                builder: (context, value, child) {
                  return Opacity(opacity: value, child: child);
                },

                child: Container(
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFA64D68), Color(0xFFE89AAF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),

                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: const Column(
                    children: [
                      Icon(Icons.hotel, size: 48, color: Colors.white),

                      SizedBox(height: 8),

                      Text(
                        'Sakura Hotel',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        'Relax. Unwind. Stay with us.',
                        style: TextStyle(fontSize: 14, color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // =====================================
              // STEP 16: CUSTOMISED GUEST NAME FIELD
              // =====================================
              TextFormField(
                controller: _nameController,

                decoration: const InputDecoration(
                  labelText: 'Guest name',
                  prefixIcon: Icon(Icons.person_outline),
                ),

                validator: validateName,
              ),

              const SizedBox(height: 16),

              // =====================================
              // STEP 16: CUSTOMISED PHONE NUMBER FIELD
              // =====================================
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,

                decoration: const InputDecoration(
                  labelText: 'Phone number',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),

                validator: validatePhone,
              ),

              const SizedBox(height: 16),

              // =====================================
              // CHECK-IN DATE PICKER
              // =====================================
              OutlinedButton.icon(
                onPressed: _pickDate,

                icon: const Icon(Icons.calendar_month),

                label: Text(
                  _checkIn == null
                      ? 'Choose check-in date'
                      : MaterialLocalizations.of(context)
                            .formatShortDate(_checkIn!),
                ),
              ),

              if (_dateError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6, left: 12),

                  child: Text(_dateError!, style: errorStyle),
                ),

              const SizedBox(height: 16),

              // =====================================
              // STEP 15: ANIMATION 2
              // ANIMATED GUEST COUNTER
              // =====================================
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),

                child: Text(
                  'Guests: ${_guests.round()}',

                  key: ValueKey(_guests.round()),

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFA64D68),
                  ),
                ),
              ),

              // Guest slider
              Slider(
                value: _guests,
                min: 1,
                max: 6,
                divisions: 5,

                label: _guests.round().toString(),

                onChanged: (value) {
                  setState(() {
                    _guests = value;
                  });
                },
              ),

              const SizedBox(height: 8),

              // =====================================
              // ROOM PREFERENCE
              // =====================================
              SegmentedButton<RoomPreference>(
                segments: const [
                  ButtonSegment(
                    value: RoomPreference.single,
                    label: Text('Single'),
                  ),

                  ButtonSegment(
                    value: RoomPreference.double,
                    label: Text('Double'),
                  ),

                  ButtonSegment(
                    value: RoomPreference.family,
                    label: Text('Family'),
                  ),
                ],

                selected: {_room},

                onSelectionChanged: (value) {
                  setState(() {
                    _room = value.first;
                  });
                },
              ),

              const SizedBox(height: 16),

              // =====================================
              // BREAKFAST OPTION
              // =====================================
              SwitchListTile(
                title: const Text('Include breakfast'),

                value: _breakfast,

                onChanged: (value) {
                  setState(() {
                    _breakfast = value;
                  });
                },
              ),

              // =====================================
              // HOTEL POLICY CHECKBOX
              // =====================================
              CheckboxListTile(
                title: const Text('I accept the hotel policy'),

                value: _accepted,

                controlAffinity: ListTileControlAffinity.leading,

                onChanged: (value) {
                  setState(() {
                    _accepted = value ?? false;
                    _policyError = null;
                  });
                },
              ),

              if (_policyError != null)
                Padding(
                  padding: const EdgeInsets.only(left: 12),

                  child: Text(_policyError!, style: errorStyle),
                ),

              const SizedBox(height: 16),

              // =====================================
              // RESERVE BUTTON
              // =====================================
              FilledButton(onPressed: _submit, child: const Text('Reserve')),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
