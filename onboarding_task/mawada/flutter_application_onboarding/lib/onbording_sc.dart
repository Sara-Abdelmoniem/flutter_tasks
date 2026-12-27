import 'package:flutter_application_onboarding/constants/appconstants.dart';
import 'package:flutter_application_onboarding/home_sc.dart';
import 'package:flutter_application_onboarding/resource/colors.dart';
import 'package:flutter_application_onboarding/resource/text_style.dart';
import 'package:material_ui/material_ui.dart';

class onbording_sc extends StatefulWidget {
  const new({super.key});

  @override
  State<onbording_sc> createState() => _onbording_scState();
}

class _onbording_scState extends State<onbording_sc> {
  int PageIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Row(
              children: [
          Container(
            width:40 ,
            height:40 ,
            alignment: Alignment.center,
            color:Colors.black ,
            child: Text(
              '0${PageIndex + 1}',
              style: AppTextStyles.number_inter_white,
            ),

          )
              ],
            ),
            Expanded(
              child: Column(
                children: [
                 Text(Appconstants.OnboardingPages[PageIndex].title, style: AppTextStyles.black_arcivo_regular),
                 SizedBox(height: 24),
                 Flexible
                 (child:
                  Image.asset(
                    Appconstants.OnboardingPages[PageIndex].image
                  )
                  ),
                 SizedBox(height: 24),
                 Text(
                  Appconstants.OnboardingPages[PageIndex].description,
                  style: AppTextStyles.black_inter_regular,)
                ],),
            ),
              SizedBox(height: 108),
              Column(
                children: [
                  SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: const RoundedRectangleBorder()
                        ),
                       onPressed: () {
                         if (PageIndex < 2) {
                            setState(() {
                              PageIndex++;
                            });
                          }
                          else{
                            Navigator.pushReplacement(
                              context, 
                              MaterialPageRoute(
                                builder: (context)=>const home_sc()
                                )
                                );
                          }
                       },
                         child: Text(PageIndex == 2 ? 'START SHOPPING' : 'NEXT', style: AppTextStyles.button_extrabold),
                         ),
                  )
                ],
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    height: 14,
                    width: 14,
                    decoration: BoxDecoration(
                      color: PageIndex == 0 ? AppColors.corange: AppColors.cblack,
                      border: Border.all(
                      color: AppColors.cblack,
                      width: 2
                      )
                    ),
                  ),
                  SizedBox(width: 8),
                  Container( 
                    height: 14,
                    width: 14,
                    decoration: BoxDecoration(
                      color: PageIndex == 1 ? AppColors.corange : AppColors.cblack,
                      border: Border.all(
                        color: AppColors.cblack,
                         width: 2
                        ),
                      )
                      ),
                  SizedBox(width: 8),
                  Container(
                    height: 14,
                    width: 14,
                    decoration: BoxDecoration(
                      color: PageIndex == 2 ? AppColors.corange : AppColors.cblack,
                      border: Border.all(
                        color: AppColors.cblack, 
                        width: 2
                        ),
                    )
                  )
                ],
              )


          ],),
        ),
      ),
    );
  }
}