import 'package:material_ui/material_ui.dart';
import 'package:styled/tokens.dart';

class Products {
  String imageSrc;
  String title;
  String subtitle;
  double price;

  Products(this.imageSrc, this.title, this.subtitle, this.price);

  static List<Products> productsData = [
    Products(
      "assets/images/jacket1.jpg",
      "Boxy Work Jacket",
      "14oz matte cotton canvas",
      340,
    ),
    Products(
      "assets/images/jacket2.jpg",
      "Ribbed Merino Knit",
      "Orange virgin wool knit",
      260,
    ),
    Products(
      "assets/images/jacket1.jpg",
      "Pleated Wool Trouser",
      "Wide-leg tailored drape",
      290,
    ),
    Products(
      "assets/images/jacket2.jpg",
      "Structured Tote",
      "Full-grain black calfskin",
      420,
    ),
  ];

  static List<ListTile> products = Products.productsData
      .map(
        (product) => ListTile(
          shape: Border.all(color: AppColors.primary, width: 2),
          contentPadding: EdgeInsets.symmetric(horizontal: 8),
          leading: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: Image.asset(product.imageSrc),
          ),
          title: Text(
            product.title,
            style: TextStyle(
              fontFamily: "Inter",
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            product.subtitle,
            style: TextStyle(fontFamily: "Inter", fontSize: 12),
          ),
          trailing: Container(
            color: AppColors.primary,
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: Text(
              "\$${product.price}",
              style: TextStyle(
                color: AppColors.onPrimary,
                fontFamily: "Inter",
                fontWeight: FontWeight.w800,
                fontSize: 13,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
      )
      .toList();
}
