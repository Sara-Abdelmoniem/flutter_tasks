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
      home: const CounterPage(),
    );
  }
}
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}
class _CounterPageState extends State<CounterPage> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("water Tracker"),
        centerTitle: true,
        backgroundColor:Colors.blue,
        //leading: const Icon(Icons.menu),
        actions: [
          //IconButton(onPressed: () {}, icon: Icon(Icons.search),),
          // IconButton(onPressed: () {}, icon: Icon(Icons.settings),),
          IconButton(onPressed: () {
            if (counter<=8) {
              setState(() {
                counter = 0;
              });
            }
          }, icon: Icon(Icons.restore),  tooltip: "Reset Counter" ,color: Colors.black),
        ],
      ),
      body: Stack(
        children: [
          Center(child: Column(mainAxisSize: MainAxisSize.min,
            children: [
                Container(width: 230, height: 230, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle,
                    boxShadow: [BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 3,
                    )]
                )
                  ,child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text("${counter/8*100}%",style: const TextStyle( fontSize: 30, fontWeight: FontWeight.bold,color: Colors.blue),),
                    Text("${counter*400}/3200ml",style: const TextStyle( fontSize: 20, fontWeight: FontWeight.bold,color: Colors.blue),),
                  ],
                ),),
                if (counter == 0)Text("Let's start drinking!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue,),)
                else if (counter <= 3)
                  Text("Good start!",style: TextStyle(fontSize:20, fontWeight:FontWeight.bold,color: Colors.blue,),)
                else if (counter < 8)
                    Text("Keep going!", style: TextStyle(fontSize:20, fontWeight: FontWeight.bold, color: Colors.blue,),)
                  else
                    Text("Congratulations!",style: TextStyle(fontSize:20, fontWeight: FontWeight.bold, color: Colors.blue,),),
                // Image.asset(
                //   "images/water.png",
                //   width: 150,
                //   height: 150,
                // ),
              ],
            ),
          ),
          Positioned(bottom: 100, right: 30,
            child: FloatingActionButton(backgroundColor:Colors.blue,foregroundColor:Colors.white,
              tooltip: "Add",
              shape: const CircleBorder(),
              onPressed: () {
                if (counter < 8) {
                  setState((){
                    counter++;
                  });
                }
              },
              child: const Icon(Icons.add),
            ),
          ),

          Positioned(bottom: 100, left: 30, child: FloatingActionButton(backgroundColor:Colors.white,
            foregroundColor:Colors.red,
            tooltip: "Remove",
            shape: const CircleBorder(),
              onPressed: () {
                if (counter > 0) {
                  setState(() {
                    counter--;
                  });
                }
              },
              child: const Icon(Icons.remove),
            ),
          ),
        ],
      ),
    );
  }
}