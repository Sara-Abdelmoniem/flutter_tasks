import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,

        home:WaterTrackerPage());
  }
}

class WaterTrackerPage  extends StatefulWidget {
  const WaterTrackerPage ({super.key});

  @override
  State<WaterTrackerPage> createState() => _WaterTracker ();
}

class _WaterTracker extends State<WaterTrackerPage> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
          toolbarHeight:100,
        title: Row(
          children:[
            const Text('Water  Tracker',style:TextStyle(color:Colors.white,fontWeight: FontWeight.bold,fontSize:25)),
            const SizedBox(width: 269),

            const Icon(Icons.refresh,color:Colors.white,size:40)
          ]
        )
      ),
      body: Center(

        child: Column(

          mainAxisAlignment:MainAxisAlignment.center,
          children: [
            const Icon(Icons.local_drink,color:Colors.blue,size:140),
            Text('$counter/8 Cups',
              style:
                TextStyle(color:Colors.black, fontWeight: FontWeight.bold,fontSize:40)
              ),
                ],
        ),
      ),floatingActionButton: Row(
          children:[
            const SizedBox(width: 30),
            FloatingActionButton(
                shape: const CircleBorder(),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,

                onPressed: (){
                  setState(() {
                    if(counter>0)
                      counter--;
                  });
                },
                child:const Icon(Icons.remove)
            ),
            const SizedBox(width: 355),
            FloatingActionButton(
                shape: const CircleBorder(),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,

                onPressed: (){
                  setState(()
                  { counter++;}
                  );
                },
                child:const Icon(Icons.add)
            ),

          ],
        ),

        ),
    );
  }
}
