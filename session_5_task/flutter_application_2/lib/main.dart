

import 'package:flutter/material.dart';

void main(){
runApp(MyWidget());
}
class MyWidget extends StatelessWidget {

  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     home:Scaffold(
    body: Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
            alignment: Alignment.center,

           children:[
             Container(
            width: double.infinity ,
            height:MediaQuery.of(context).size.height / 4, 
            color: Colors.purple,
            ),

             Positioned(
              bottom: -70 ,
              child: CircleAvatar(
                radius: 70,
                child: ClipOval(
                  child: Image.network(
                  'https://picsum.photos/id/237/300',
                  width:140 ,
                  height: 140,
                  loadingBuilder: (context, child, progress){
                    if (progress==null){
                      return child;
                    }
                  return const CircularProgressIndicator();
                  
                  },

                  errorBuilder: (context, error, stackTrace) {
                    return const Text('oops! It was a dog photo');
                  }
                  )
                    ),
                       ),
                          ),
              ]

                ),
                SizedBox(height:90),
                Text('Mawada',
                style: TextStyle(fontSize: 40),
                )
     ]
        
      
    )
    ),
     );

  }

}

