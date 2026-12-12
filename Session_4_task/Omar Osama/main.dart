import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: WaterTracker(),
    );
  }
}

class WaterTracker extends StatefulWidget {
  const WaterTracker ({super.key});

  @override
  State<WaterTracker> createState() => _WaterTracker();
}

class _WaterTracker extends State<WaterTracker> {
int counter=0 ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Water Tracker"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body : Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon (
                    Icons.local_drink,
                    color: Colors.blue ,
                    size: 100,
                  ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$counter /8 cups"),
            ],
          ),

        ],
            ),
        ),
      floatingActionButton: Row (
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          FloatingActionButton(
          onPressed: () {
if (counter < 8) {
  setState(() {
    counter++;
  });
}
    },
      child: Icon(Icons.add),
    ),
    FloatingActionButton(
    onPressed: () {
      if (counter > 0) {
        setState(() {
          counter--;
        });
      }
    },
    child: Icon(Icons.remove),
    ),
    ],
      ),
    );

  }
}
