// ignore: deprecated_member_use
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Water Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const WaterTrackerPage(),
    );
  }
}

class WaterTrackerPage extends StatefulWidget {
  const WaterTrackerPage({super.key});

  @override
  State<WaterTrackerPage> createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  static const int _goal = 8;
  int _counter = 0;

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _addCup() {
    if (_counter >= _goal) {
      _showMessage('Already hit $_goal cups today.');
      return;
    }

    setState(() {
      _counter++;
    });

    if (_counter == _goal) {
      _showMessage('Nice—8 cups done for today.');
    }
  }

  void _removeCup() {
    if (_counter == 0) return;

    setState(() {
      _counter--;
    });
  }

  void _resetCups() {
    if (_counter == 0) return;

    setState(() {
      _counter = 0;
    });
    _showMessage('Counter reset to 0.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Tracker'),
        actions: [
          IconButton(
            onPressed: _resetCups,
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.local_drink,
              size: 112,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            Text(
              '$_counter / $_goal Cups',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              _counter == _goal
                  ? 'Daily target complete'
                  : '${_goal - _counter} left to go',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: _counter > 0 ? _removeCup : null,
                  style: OutlinedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(18),
                  ),
                  child: const Icon(Icons.remove, size: 28),
                ),
                const SizedBox(width: 28),
                FilledButton(
                  onPressed: _addCup,
                  style: FilledButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(18),
                  ),
                  child: const Icon(Icons.add, size: 28),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}