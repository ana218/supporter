import 'package:flutter/material.dart';

import '../../public/theme/app_colors.dart';
import '../../public/widgets/const/custom_container_widget.dart';

class CustomScaffoldWidget extends StatelessWidget {
  const CustomScaffoldWidget({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.drawer,
    this.floatingActionButton,
  });
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? floatingActionButton;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: appBar,
      backgroundColor: AppColors.bg,
      body: CustomContainerWidget(
        width: double.infinity,
        height: double.infinity,
        padding: 0,
        borderRadius: 0,
        boxShadow: false,
        color: AppColors.bg,
        // isGradient: AuthCubit.darkMode,
        child: Stack(
          children: [
            // CustomImageWidget(opacity: .15, assetImage: Images.bg),
            SafeArea(
              bottom: false,
              // maintainBottomViewPadding: true,
              child: Column(
                children: [
                  Expanded(child: body),
                  if (bottomNavigationBar != null) SizedBox(height: 70),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
      drawer: drawer,
      floatingActionButton: floatingActionButton,
    );
  }
}
