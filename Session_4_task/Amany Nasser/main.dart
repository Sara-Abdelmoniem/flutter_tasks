import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: WaterTrackerPage());
  }
}

class WaterTrackerPage extends StatefulWidget {
  @override
  State<WaterTrackerPage> createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  int _cups = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Water Tracker"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _cups = 0;
              });
            },
          ),
        ],
      ),

      body: Center(
        child: Column(
          children: [
            Icon(Icons.local_drink, size: 100, color: Colors.blue),
            Text("$_cups / 8 cups"),
            SizedBox(height: 500),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton.filled(
                  icon: Icon(Icons.remove),
                  onPressed: () {
                    setState(() {
                      if (_cups > 0) {
                        _cups--;
                      } else {
                        return;
                      }
                    });
                  },
                ),

                IconButton.filled(
                  icon: Icon(Icons.add),
                  onPressed: () {
                    setState(() {
                      _cups++;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
