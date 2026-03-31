import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'widget/onboarding_widget.dart';
import '../../../public/routes/routes.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../../public/widgets/const/navigation.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class OnBoardingmodel {
  String image1;
  String title;
  String body;
  OnBoardingmodel({
    required this.image1,
    required this.title,
    required this.body,
  });
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  var pagecontroller = PageController();
  bool islast = false;

  final List<OnBoardingmodel> onBoarding = [
    OnBoardingmodel(
      image1: "assets/images/1.jpg",
      title: 'Strings.trackYourAssets',
      body: 'Strings.trackYourAssetsDesc',
    ),
    OnBoardingmodel(
      image1:
          "assets/images/2.jpg", // Replace with new asset: onboarding_document.png
      title: 'Strings.documentRenewals',
      body: 'Strings.documentRenewalsDesc',
    ),
    OnBoardingmodel(
      image1:
          "assets/images/3.jpg", // Replace with new asset: onboarding_family.png
      title: 'Strings.familyCollaboration',
      body: 'Strings.familyCollaborationDesc',
    ),
    OnBoardingmodel(
      image1:
          "assets/images/4.jpg", // Replace with new asset: onboarding_bell.png
      title: 'Strings.smartNotifications',
      body: 'Strings.smartNotificationsDesc',
    ),
  ];

  @override
  void dispose() {
    pagecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg, // Uses standard background color
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pagecontroller,
                itemCount: onBoarding.length,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (val) {
                  setState(() {
                    islast = (val == onBoarding.length - 1);
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingWidget(
                    imagePath: onBoarding[index].image1,
                    title: onBoarding[index].title,
                    description: onBoarding[index].body,
                  );
                },
              ),
            ),
            _buildBottomControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 32.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Dot Indicators
          SmoothPageIndicator(
            controller: pagecontroller,
            count: onBoarding.length,
            effect: ExpandingDotsEffect(
              dotColor: AppColors.grey,
              activeDotColor: AppColors.blue,
              dotHeight: 8,
              dotWidth: 8,
              expansionFactor: 3,
              spacing: 8.0,
            ),
          ),
          const SizedBox(height: 32),
          // Buttons Row
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: islast ? Strings.logIn : Strings.skip,
                  buttonWhite:
                      true, // Transparent/Dark with white text based on theme
                  buttonColor: AppColors.black, // Dark button as seen in design
                  styleTextButton: AppText.whiteM,
                  ontap: () {
                    if (islast) {
                      _goToLogin();
                    } else {
                      _onSkip();
                    }
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomButton(
                  text: islast ? Strings.getStarted : Strings.next,
                  buttonColor:
                      AppColors.blue, // Primary blue button from design
                  styleTextButton: AppText.whiteM,
                  ontap: () {
                    if (!islast) {
                      _onNext();
                    } else {
                      _getStarted();
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _onNext() {
    pagecontroller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onSkip() {
    pagecontroller.jumpToPage(onBoarding.length - 1);
  }

  void _goToLogin() {
    // TODO: Navigate to Login Screen
    print("Navigating to Login");
    Navigation.pushNamed(
      context,
      AppRoutes.login,
      type: PageTransitionType.sharedAxisScale,
    );
  }

  void _getStarted() {
    Navigation.pushNamed(
      context,
      AppRoutes.register,
      type: PageTransitionType.sharedAxisScale,
    );
  }
}
