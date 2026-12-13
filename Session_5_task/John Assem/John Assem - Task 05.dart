import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Profile());
  }
}

class Profile extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final headerHeight = screenHeight * 0.25;
    final imageSize = headerHeight * 0.90;

    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(height: headerHeight, color: Colors.blue),
              Positioned(
                left: (screenWidth - imageSize) / 2,
                right: (screenWidth - imageSize) / 2,
                bottom: imageSize / -2,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  height: imageSize,
                  width: imageSize,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9999),
                    gradient: RadialGradient(colors: [Colors.white, Colors.amber]),
                  ),
                  child: Image.network(
                    "https://lh3.googleusercontent.com/a/ACg8ocIhV_7I-b_ox14FuA58GF-t3QSSx7idxiiqa_yPQxoLsqAL3bmX=s360-c-no",
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }

                      return Center(child: CircularProgressIndicator(color: Colors.blue));
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Text(
                          "JA",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: imageSize * 0.5,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: imageSize * 0.65),
          Text(
            "John Assem",
            style: TextStyle(
              color: Colors.blue,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}