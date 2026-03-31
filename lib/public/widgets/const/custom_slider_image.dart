import 'dart:async';

import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../theme/app_colors.dart';
import '../../theme/theme.dart';
import 'custom_image_widget.dart';

class CustomSliderImage extends StatefulWidget {
  const CustomSliderImage({
    super.key,
    this.height,
    this.margin,
    required this.imageList,
    this.borderRadius = space15,
    this.stackWidget,
    this.stackAlignment,
    this.designNum = 1,
  });

  final List<String> imageList;
  final double? height;
  final double? margin;
  final double? borderRadius;
  final Widget? stackWidget;
  final AlignmentGeometry? stackAlignment;
  final int designNum;

  @override
  State<CustomSliderImage> createState() => _CustomSliderImageState();
}

class _CustomSliderImageState extends State<CustomSliderImage> {
  PageController pagecontroller = PageController(initialPage: 0);

  int _currentPage = 0;

  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_currentPage < widget.imageList.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      pagecontroller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return widget.designNum == 1
        ? Design1(
            pagecontroller: pagecontroller,
            imageList: widget.imageList,
            height: widget.height,
            margin: widget.margin,
            borderRadius: widget.borderRadius,
            stackWidget: widget.stackWidget,
            stackAlignment: widget.stackAlignment,
          )
        : Design2(
            pagecontroller: pagecontroller,
            imageList: widget.imageList,
            height: widget.height,
            margin: widget.margin,
            borderRadius: widget.borderRadius,
            stackWidget: widget.stackWidget,
            stackAlignment: widget.stackAlignment,
          );
  }
}

// Design1
// =====================================
class Design1 extends StatelessWidget {
  const Design1({
    super.key,
    required this.pagecontroller,
    required this.imageList,
    this.height,
    this.margin,
    this.borderRadius = space15,
    this.stackWidget,
    this.stackAlignment,
  });

  final PageController pagecontroller;
  final double? height;
  final double? margin;
  final double? borderRadius;
  final List<String> imageList;
  final Widget? stackWidget;
  final AlignmentGeometry? stackAlignment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(margin ?? 0),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: height ?? 250,
            child: PageView.builder(
              controller: pagecontroller,
              itemCount: imageList.length,
              physics: const BouncingScrollPhysics(),
              onPageChanged: (val) {},
              itemBuilder: (context, index) {
                final item = imageList[index];
                return CustomImageWidget(
                  image: item,
                  // fit: BoxFit.fitHeight,
                  borderRadius: borderRadius,
                  stackWidget: stackWidget,
                  stackAlignment: stackAlignment,
                );
              },
            ),
          ),
          if (imageList.isNotEmpty && imageList.length > 1) ...[
            const SizedBox(height: space10),
            Center(
              child: SmoothPageIndicator(
                controller: pagecontroller,
                count: imageList.length,
                effect: ExpandingDotsEffect(
                  dotColor: AppColors.grey,
                  activeDotColor: AppColors.app,
                  dotHeight: 5,
                  dotWidth: 5,
                  expansionFactor: 5,
                  spacing: 3.0,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Design2
// =====================================
class Design2 extends StatefulWidget {
  const Design2({
    super.key,
    required this.pagecontroller,
    required this.imageList,
    this.height,
    this.margin,
    this.borderRadius = space15,
    this.stackWidget,
    this.stackAlignment,
  });

  final PageController pagecontroller;
  final double? height;
  final double? margin;
  final double? borderRadius;
  final List<String> imageList;
  final Widget? stackWidget;
  final AlignmentGeometry? stackAlignment;

  @override
  State<Design2> createState() => _Design2State();
}

class _Design2State extends State<Design2> {
  int? myIndex;

  void setIndex(int? imageIndex) {
    setState(() => myIndex = imageIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(widget.margin ?? 0),
      child: SizedBox(
        // width: double.infinity,
        height: widget.height ?? 250,
        child: Row(
          spacing: space10,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.imageList.isNotEmpty) ...[
              Expanded(
                child: PageView.builder(
                  controller: widget.pagecontroller,
                  itemCount: widget.imageList.length,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (val) => setIndex(val),
                  itemBuilder: (context, index) {
                    final item = widget.imageList[myIndex ?? index];
                    return CustomImageWidget(
                      image: item,
                      // fit: BoxFit.fitHeight,
                      borderRadius: widget.borderRadius,
                      stackWidget: widget.stackWidget,
                      stackAlignment: widget.stackAlignment,
                    );
                  },
                ),
              ),
              if (widget.imageList.length > 1) ...[
                SingleChildScrollView(
                  child: Column(
                    spacing: space10,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(widget.imageList.length, (index) {
                      return CustomImageWidget(
                        width: 50,
                        height: 50,
                        hasBorder: myIndex == index,
                        borderColor: AppColors.app,
                        borderWidth: 2,
                        image: widget.imageList[index],
                        onTap: () => setIndex(index),
                      );
                    }),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
