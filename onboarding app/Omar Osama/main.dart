import 'package:material_ui/material_ui.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProfileScreen(),
    );
  }
}
class ProfileScreen extends StatelessWidget {
@override
Widget build(BuildContext context) {
var height = MediaQuery.of(context).size.height;

return Scaffold(
body: Column(
children: [
Stack(
clipBehavior: Clip.none,
children: [
Container(
height: height / 4,
color: Colors.blue,
),
Positioned(
bottom: -50,
left: 0,
right: 0,
child: CircleAvatar(
radius: 50,
child: ClipOval(
child: Image.network(
'https://i.pinimg.com/736x/1e/43/a0/1e43a01262868b9b3a59912cb2e746f0.jpg',
width: 100,
height: 100,
fit: BoxFit.cover,
loadingBuilder: (context, child, progress) {
if (progress == null) {
return child;
}
return CircularProgressIndicator();
},
errorBuilder: (context, error, stackTrace) {
return Text('Image failed to load');
},
),
),
),
),
],
),
SizedBox(height: 60),
Text(
'Omar Osama',
style: TextStyle(fontSize: 24),
),
],
),
);
}}

