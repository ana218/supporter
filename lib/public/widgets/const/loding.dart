import 'package:flutter/material.dart';

import 'package:shimmer/shimmer.dart';
import 'package:supporter/public/theme/theme.dart';

import '../../theme/app_colors.dart';
import 'custom_container_widget.dart';

Widget genericLoadingWidgetForCarousalWithShimmerEffect(BuildContext context) {
  return SizedBox(
    height: 170,
    child: Shimmer.fromColors(
      baseColor: AppColors.white,
      highlightColor: AppColors.grey,
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 1,
        itemBuilder: (_, __) => Padding(
          padding: const EdgeInsets.only(bottom: 5.0),
          child: Row(
            spacing: space10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              loadingWidgetGenericContainerWidget(width: 70, height: 70.0),
              Expanded(
                child: Column(
                  spacing: space10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    loadingWidgetGenericContainerWidget(),
                    loadingWidgetGenericContainerWidget(),
                    loadingWidgetGenericContainerWidget(),
                    loadingWidgetGenericContainerWidget(),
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

Widget loadingWidgetGenericContainerWidget({
  double width = double.infinity,
  double height = 10,
}) {
  return CustomContainerWidget(
    width: width,
    height: height,
    borderRadius: 5,
    color: AppColors.grey,
  );
}
