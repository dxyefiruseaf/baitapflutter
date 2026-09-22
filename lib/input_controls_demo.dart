//Đặng Trường Duy - 26A4040718
import 'package:flutter/material.dart';

class InputControlsDemo extends StatefulWidget {
  const InputControlsDemo({super.key});

  @override
  State<InputControlsDemo> createState() => _InputControlsDemoState();
}

class _InputControlsDemoState extends State<InputControlsDemo> {
  double _rating = 50;
  bool _isActive = false;
  String? _selectedGenre;
  DateTime? _selectedDate;

  Future<void> _pickDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 2 - Input Controls'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Rating (Slider)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Slider(
            value: _rating,
            min: 0,
            max: 100,
            divisions: 10,
            label: _rating.round().toString(),
            onChanged: (value) {
              setState(() {
                _rating = value;
              });
            },
          ),
          Text('Current value: ${_rating.round()}'),

          const SizedBox(height: 24),

          const Text(
            'Active (Switch)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Is movie active?'),
            value: _isActive,
            onChanged: (value) {
              setState(() {
                _isActive = value;
              });
            },
          ),
          Text('Status: ${_isActive ? "Active" : "Inactive"}'),

          const SizedBox(height: 24),

          const Text(
            'Genre (RadioListTile)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          RadioListTile<String>(
            title: const Text('Action'),
            value: 'Action',
            groupValue: _selectedGenre,
            onChanged: (value) {
              setState(() {
                _selectedGenre = value;
              });
            },
          ),
          RadioListTile<String>(
            title: const Text('Comedy'),
            value: 'Comedy',
            groupValue: _selectedGenre,
            onChanged: (value) {
              setState(() {
                _selectedGenre = value;
              });
            },
          ),
          Text('Selected genre: ${_selectedGenre ?? "None"}'),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_month),
            label: const Text('Open Date Picker'),
          ),

          const SizedBox(height: 12),

          Text(
            _selectedDate == null
                ? 'Selected date: None'
                : 'Selected date: '
                    '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
          ),
        ],
      ),
    );
  }
}