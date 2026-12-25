class OnboardingScreens {
  String heading;
  String imageSrc;
  String desc;

  OnboardingScreens(this.heading, this.imageSrc, this.desc);

  static List<OnboardingScreens> screens = [
    OnboardingScreens(
      "CURATED PIECES",
      "assets/images/splashimg1.png",
      "Limited-run architectural garments sourced directly from independent studios.",
    ),
    OnboardingScreens(
      "PURE SILHOUETTE",
      "assets/images/splashimg2.png",
      "Heavyweight wool, crisp poplin, and sharp tailoring built for daily rotation.",
    ),
    OnboardingScreens(
      "DROP READY",
      "assets/images/splashimg3.png",
      "Direct access to weekly boutique releases with zero clutter and fast dispatch.",
    ),
  ];
}
