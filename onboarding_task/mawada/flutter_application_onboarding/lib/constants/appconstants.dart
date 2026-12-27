import 'package:flutter_application_onboarding/resource/app_images.dart';
import 'package:flutter_application_onboarding/ui/ui_model.dart';

class Appconstants {
  Appconstants._();
  static final List<PageModel> OnboardingPages= [
    PageModel(title: 'CURATED PIECES',
    image:AppImages.onboarding1 ,
    description: 'Limited-run architectural garments sourced directly\nfrom independent studios.'), 

    PageModel(title: 'PURE SILHOUETTE',
    image:AppImages.onboarding2 ,
    description: 'Heavyweight wool, crisp poplin, and sharp tailoring\nbuilt for daily rotation.'), 

    PageModel(title: 'DROP READY',
    image:AppImages.onboarding3 ,
    description: 'Direct access to weekly boutique releases with\nzero clutter and fast dispatch.'),
  ];
  }
