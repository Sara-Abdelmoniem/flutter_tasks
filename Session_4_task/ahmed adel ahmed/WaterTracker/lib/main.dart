// ignore: deprecated_member_use
import 'package:flutter/material.dart';

// ============================| الداله الرائيسية لتشغيل التطبيق |===============================

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WaterTrackerPage(),
    );
  }
}

class WaterTrackerPage extends StatefulWidget {
  const WaterTrackerPage({super.key});

  @override
  State<WaterTrackerPage> createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  num counter = 0;
  @override
  Widget build(BuildContext context) {
    //===============| تعريف متغير لحساب نسبة التعبئة بناءً على عدد الأكواب |========================

    double fillPercent = (counter / 8).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Water Tracker',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 32,
          ),
        ),
        backgroundColor: Colors.blue,

        // =============| إضافة زر إعادة تعيين في شريط التطبيق |===============
        actions: [
          IconButton(
            onPressed: () {
              counter = 0;
              setState(() {});
            },
            icon: const Icon(Icons.refresh, color: Colors.white),
          ),
        ],
      ),

      // ===============| تصميم واجهة المستخدم |=============================
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ===============| إضافة مسافة بين العناصر |=========================

            const Spacer(),

            // ===============| إضافة أيقونة كوب الماء مع تأثير التدرج اللوني |=========================
            ShaderMask(
              shaderCallback: (Rect bounds) {
                return LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: const [
                    Colors.blue,
                    Colors.blue,
                    Colors.grey,
                    Colors.grey,
                  ],
                  stops: [0.0, fillPercent, fillPercent, 1.0],
                ).createShader(bounds);
              },
              child: const Icon(
                Icons.local_drink,
                size: 120,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),

            // ===============| إضافة نص لعرض عدد الأكواب |=========================
            Text(
              "$counter / 8 Cups",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const Spacer(),

            // =================| اضافه ابعاد لتجنب تداخل الازرار مع حواف الشاشة |======================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ======================| اضافه زرار نقصاً عدد الاكواب |===================

                  ElevatedButton(
                    onPressed: counter > 0
                        ? () {
                            setState(() {
                              counter--;
                            });
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(16),
                    ),
                    child: const Icon(
                      Icons.remove,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),

                  // ===========| اضافه زرار زيادة عدد الاكواب |===============
                  ElevatedButton(
                    onPressed: counter < 8
                        ? () {
                            setState(() {
                              counter++;
                            });
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(16),
                    ),
                    child: const Icon(Icons.add, size: 50, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
