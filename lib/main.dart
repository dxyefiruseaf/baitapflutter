//Đặng Trường Duy - 26A4040718
import 'package:flutter/material.dart';

import 'core_widgets_demo.dart';
import 'input_controls_demo.dart';
import 'layout_demo.dart';
import 'app_structure_demo.dart';
import 'common_ui_fixes_demo.dart';

void main() {
  runApp(const Lab4App());
}

class Lab4App extends StatelessWidget {
  const Lab4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 4 - Flutter UI Fundamentals',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Lab4HomePage(),
    );
  }
}

class Lab4HomePage extends StatelessWidget {
  const Lab4HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final exercises = [
      (
        title: 'Exercise 1 - Core Widgets Demo',
        page: const CoreWidgetsDemo(),
      ),
      (
        title: 'Exercise 2 - Input Controls Demo',
        page: const InputControlsDemo(),
      ),
      (
        title: 'Exercise 3 - Layout Demo',
        page: const LayoutDemo(),
      ),
      (
        title: 'Exercise 4 - App Structure & Theme',
        page: const AppStructureDemo(),
      ),
      (
        title: 'Exercise 5 - Common UI Fixes',
        page: const CommonUiFixesDemo(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 - Flutter UI Fundamentals'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final exercise = exercises[index];

          return Card(
            child: ListTile(
              title: Text(exercise.title),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => exercise.page,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}