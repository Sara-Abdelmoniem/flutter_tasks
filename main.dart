import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const StyledApp());

class StyledApp extends StatelessWidget {
  const StyledApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('STYLED', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            Container(width: 150, height: 10, color: const Color(0xFFFF4D00)),
            const SizedBox(height: 10),
            const Text('CONTEMPORARY ARCHIVE & BOUTIQUE', style: TextStyle(fontSize: 10, letterSpacing: 1.2)),
          ],
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int i = 0;

  static const List<String> nums = ['01', '02', '03'];
  static const List<String> titles = ['CURATED PIECES', 'PURE SILHOUETTE', 'DROP READY'];
  static const List<String> descs = [
    'Limited-run architectural garments.',
    'Heavyweight wool and sharp tailoring.',
    'Direct access to weekly releases.',
  ];
  static const List<String> imgs = [
    'assets/images/onboarding1.png',
    'assets/images/onboarding2.png',
    'assets/images/onboarding3.png',
  ];
  static const List<String> btns = ['NEXT', 'NEXT', 'START SHOPPING'];

  void next() {
    if (i < 2) {
      setState(() => i++);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Text(nums[i], style: const TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 16),
              Text(titles[i], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              Expanded(
                child: Image.asset(
                  imgs[i],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFFF4F4F4),
                    child: const Center(child: Icon(Icons.checkroom, size: 64)),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(descs[i], style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(),
                  ),
                  onPressed: next,
                  child: Text(btns[i]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<String> names = [
    'Boxy Work Jacket',
    'Ribbed Merino Knit',
    'Pleated Wool Trouser',
    'Structured Tote',
  ];
  static const List<String> subs = [
    '14oz matte cotton canvas',
    'Orange virgin wool knit',
    'Wide-leg tailored drape',
    'Full-grain black calfskin',
  ];
  static const List<String> prices = [r'$340', r'$260', r'$290', r'$420'];
  static const List<String> imgs = [
    'assets/images/jacket.png',
    'assets/images/knit.png',
    'assets/images/trouser.png',
    'assets/images/tote.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('STYLED', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Search garments, fabrics...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.zero),
              ),
            ),
            const SizedBox(height: 14),
            Stack(
              alignment: Alignment.bottomLeft,
              children: [
                SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/hero.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFFF4F4F4),
                      child: const Center(child: Icon(Icons.checkroom, size: 64)),
                    ),
                  ),
                ),
                Container(
                  color: const Color(0xFFFF4D00),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: const Text(
                    'NEW SEASON',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text('THE RAIL', style: TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            for (int idx = 0; idx < names.length; idx++)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: SizedBox(
                  width: 48,
                  height: 48,
                  child: Image.asset(
                    imgs[idx],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFFF4F4F4),
                      child: const Icon(Icons.inventory_2_outlined),
                    ),
                  ),
                ),
                title: Text(names[idx]),
                subtitle: Text(subs[idx]),
                trailing: Container(
                  color: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Text(prices[idx], style: const TextStyle(color: Colors.white)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}