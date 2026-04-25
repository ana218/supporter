import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

import 'public/routes/routes.dart';
import 'public/shared/images.dart';
import 'public/widgets/const/custom_image_widget.dart';
import 'public/widgets/const/navigation.dart';
import 'src/nav_bar/custom_scaffold_widget.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Offset> moveAnimation;
  late Animation<double> scaleAnimation;
  int animationTime = 4;
  @override
  void didChangeDependencies() async {
    await animation();
    // TODO: implement initState
    super.didChangeDependencies();
  }

  Future<void> animation() async {
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: animationTime),
    );
    scaleAnimation = Tween<double>(begin: 0, end: .2).animate(
      CurvedAnimation(
        parent: controller,
        curve: Interval(0, 0.6, curve: Curves.easeInOut),
      ),
    );
    moveAnimation = Tween<Offset>(begin: Offset(0, 0), end: Offset(0, -4))
        .animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(.6, 1, curve: Curves.easeInOut),
          ),
        );
    controller.forward();
    Future.delayed(Duration(seconds: animationTime), () {
      Navigation.pushNamed(
        context,
        AppRoutes.onBoarding,
        // AppRoutes.updatePage,
        type: PageTransitionType.sharedAxisScale,
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      body: Center(
        child: ScaleTransition(
          scale: scaleAnimation,
          child: SlideTransition(
            position: moveAnimation,
            child: CustomImageWidget(assetImage: Images.logo),
            // child: CustomImageWidget(assetImage: Images.splashbg),
          ),
        ),
      ),
    );
  }
}
