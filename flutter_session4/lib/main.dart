import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main()
{
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    );
  }
}
class ProfileScreen extends StatelessWidget {
  const new ({super.key});

  @override
  Widget build (BuildContext context)
  {
    double screen =MediaQuery.of(context).size.height;
    double header =screen*0.28;
    return Scaffold(
      backgroundColor: Color(0Xffb9e1fa),
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container
                (
                width: double.infinity,
                height: header,
                color: Color(0Xfffab9f8),
                child: const Center(
                  child: Text(
                    "My Profile",style: TextStyle(
                    color: Colors.indigo,fontSize: 26,fontWeight: FontWeight.bold,),
                  ),
                ),
              ),
              Positioned
                (bottom: -55,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Color(0XFF93BBF0),

                    child: ClipOval(child: Image.network('https://www.istockphoto.com/vector/monochrome-female-silhouette-with-short-hair-gm2212478701-629412559',
                      width: 110,height: 110,fit: BoxFit.cover,

                      loadingBuilder: (context,child,loadingProgress)
                      {
                        {
                          if (loadingProgress==null) return child;
                        }
                        return Center(child:CircularProgressIndicator(),);
                      },

                      errorBuilder: (context,child,stackTrace)
                      {
                        return Center(
                          child: Text(
                            "failed to load image",
                            textAlign:TextAlign.center,
                            style: TextStyle(fontSize: 12),),
                        );
                      },
                    ),),
                  ))
            ],
          ),

          SizedBox(height: 70,),
          Text("NOUR",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold,color: Colors.indigo),)
        ],

      ),
    );
  }
}

