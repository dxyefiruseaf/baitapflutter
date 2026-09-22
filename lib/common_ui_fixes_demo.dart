//Đặng Trường Duy - 26A4040718
import 'package:flutter/material.dart';

class CommonUiFixesDemo extends StatefulWidget {
  const CommonUiFixesDemo({super.key});

  @override
  State<CommonUiFixesDemo> createState() => _CommonUiFixesDemoState();
}

class _CommonUiFixesDemoState extends State<CommonUiFixesDemo> {
  int _counter = 0;
  DateTime? _selectedDate;

  final List<String> movies = const [
    'Movie A',
    'Movie B',
    'Movie C',
    'Movie D',
  ];

  Future<void> _openDatePicker() async {
    // FIX 4:
    // showDatePicker is called using a valid BuildContext from this State.
    final DateTime? result = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (result != null) {
      // FIX 3:
      // setState() rebuilds the UI after state changes.
      setState(() {
        _selectedDate = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5 - Common UI Fixes'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Correct ListView inside Column using Expanded',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // FIX 1:
          // Expanded gives ListView the remaining available height.
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.movie),
                  title: Text(movies[index]),
                );
              },
            ),
          ),

          // FIX 2:
          // SingleChildScrollView prevents overflow when this bottom
          // section becomes too tall on smaller screens.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    // FIX 3: state must be changed inside setState().
                    setState(() {
                      _counter++;
                    });
                  },
                  child: Text('Counter: $_counter'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _openDatePicker,
                  child: const Text('Choose Date'),
                ),
                const SizedBox(width: 12),
                Text(
                  _selectedDate == null
                      ? 'No date selected'
                      : '${_selectedDate!.day}/'
                        '${_selectedDate!.month}/'
                        '${_selectedDate!.year}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}