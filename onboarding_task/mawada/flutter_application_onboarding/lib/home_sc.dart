import 'package:flutter_application_onboarding/product_card.dart';
import 'package:flutter_application_onboarding/resource/text_style.dart';
import 'package:material_ui/material_ui.dart';

class home_sc extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body:SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child:SingleChildScrollView(
            child: Column(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                      padding: const EdgeInsets.only(bottom: 16),
                      decoration: const BoxDecoration(
                            border: Border(
                            bottom: BorderSide(color: Colors.black, width: 2)
                      )
                    ),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('STYLED',style: AppTextStyles.black_arcivo_regular),
                    Container(
                      height:44,
                      width:44,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 2
                        )
                      ),
                    child: IconButton(
                      onPressed:(){},
                       icon:const Icon(
                        Icons.shopping_bag_outlined,
                        size:22
                        )
                        )
                    )
                  ],
                )
                ),
                SizedBox(height: 24),
                Container(
                  height: 42,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 2,
                    ),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search garments, fabrics...',
                      border: InputBorder.none,
                    ),
                  ),
               ),
               SizedBox(height: 24),
              Stack(
               clipBehavior: Clip.none,
              children: [
               Container(
                height: 338,
                width: double.infinity,
                 decoration: BoxDecoration(
                   border: Border.all(color: Colors.black, width: 2),
              ),
                child: Image.asset('assets/images/Background.png',
                  fit: BoxFit.contain,
                   ),
               
               ),
               Positioned(
                bottom:-10 ,
                left:14 ,
                child: Container(
                   padding: EdgeInsets.symmetric(
                     horizontal: 23,
                     vertical: 5
                     ),
                  decoration: BoxDecoration(
                     color: Colors.deepOrange,
                     border: Border.all(
                      color: Colors.black,
                      width: 2
                     )
              
                  ),
                  child: Text(
                    'NEW SEASON',
                    style: AppTextStyles.button_extrabold.copyWith(
                      color: Colors.black
                      ),
                    ),
                    ),
            
                )
              ]
                ),
                SizedBox(height: 38),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    
                     Text('THE RAIL',
                      style: AppTextStyles.section_title
                      ),
                  ],
                ),
                SizedBox(height: 12),
                ProductCard(
                  image: 'assets/images/Boxy Work Jacket.png',   
                  name: 'Boxy Work Jacket',
                  description: '14oz matte cotton canvas',
                  price: '\$340',
               ),
               const SizedBox(height: 12),
               ProductCard(
                 image: 'assets/images/Ribbed Merino Knit.png',
                 name: 'Ribbed Merino Knit',
                 description: 'Orange virgin wool knit',
                price: '\$260',
               ),
               const SizedBox(height: 12),
               ProductCard(
                 image: 'assets/images/Boxy Work Jacket.png',
                 name: 'Pleated Wool Trouser',
                 description: 'Wide-leg tailored drape',
                 price: '\$290',
              ),
              const SizedBox(height: 12),
              ProductCard(
                image: 'assets/images/Ribbed Merino Knit.png',
                name: 'Structured Tote',
                description: 'Full-grain black calfskin',
                price: '\$420',
              ),
              ]
              ),
          )
          
          )
          )
        );
        }
     }
     