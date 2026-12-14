import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WaterTrackerPage(),
    );
  }
}

class WaterTrackerPage extends StatefulWidget {

  @override
  State<WaterTrackerPage> createState() {
    return _WaterTrackerPageState();
  }
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Water Tracker"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                counter = 0;
              });
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Icon(
                      Icons.local_drink,
                      size: 130,
                      color: Colors.blue,
                    ),

                    SizedBox(height: 20),

                    Text(
                      "$counter / 8 Cups",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                FloatingActionButton(
                  heroTag: "minus",
                  onPressed: () {
                    if (counter > 0) {
                      setState(() {
                        counter--;
                      });
                    }
                  },
                  child: Icon(Icons.remove),
                ),

                FloatingActionButton(
                  heroTag: "plus",
                  onPressed: () {
                    if (counter < 8) {
                      setState(() {
                        counter++;
                      });
                    }
                  },
                  child: Icon(Icons.add),
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}