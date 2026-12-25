import 'package:material_ui/material_ui.dart';
import 'package:styled/products.dart';
import 'package:styled/tokens.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.0),
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          scrolledUnderElevation: 0,
          backgroundColor: AppColors.surface,
          shape: Border(bottom: BorderSide(color: AppColors.primary, width: 2)),
          toolbarHeight: 62,
          title: Text("STYLED", style: TextStyle(fontSize: 22)),
          actions: [
            IconButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(),
                side: BorderSide(color: AppColors.primary, width: 2),
              ),
              icon: Icon(Icons.shopping_bag_outlined, color: AppColors.primary),
            ),
          ],
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: SingleChildScrollView(
            child: Column(
              spacing: 24,
              children: [
                SearchBar(
                  leading: Icon(Icons.search),
                  hintText: "Search germents, fabrics...",
                  backgroundColor: WidgetStatePropertyAll(AppColors.surface),
                  elevation: WidgetStatePropertyAll(0),
                  textStyle: WidgetStatePropertyAll(
                    TextStyle(fontFamily: "Inter"),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      side: BorderSide(color: AppColors.primary, width: 2),
                    ),
                  ),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: MediaQuery.heightOf(context) * 0.45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                      child: Image.asset("assets/images/samplejacket.png"),
                    ),
                    Positioned(
                      bottom: -14,
                      left: 16,
                      child: Container(
                        width: 140,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          border: Border.all(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          "NEW SEASON",
                          style: TextStyle(
                            fontFamily: "Inter",
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(top: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 16,
                    children: [
                      Text(
                        "THE RAIL",
                        style: TextStyle(
                          fontFamily: "Inter",
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                          letterSpacing: 1.8,
                        ),
                      ),
                      ...Products.products,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}