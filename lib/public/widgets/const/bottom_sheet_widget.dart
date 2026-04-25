import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';

bottomSheetWidget(
  context,
  String title,
  // Widget contentWidget,
  Widget Function(ScrollController scrollController) contentBuilder, {
  Function()? clearButton,
  double? height,
  double? minHeight,
  double? maxHeight,
  Color? color,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: CustomContainerWidget(
              padding: space20,
              color: color ?? AppColors.white,
              borderRadiusStyle: const BorderRadius.only(
                topLeft: Radius.circular(space20),
                topRight: Radius.circular(space20),
              ),
              child: DraggableScrollableSheet(
                expand: false,
                initialChildSize: minHeight ?? 0.25,
                minChildSize: minHeight ?? 0.25,
                maxChildSize: maxHeight ?? 0.4,
                builder: (context, scrollController) {
                  return Column(
                    spacing: space20,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          if (clearButton != null) ...[
                            InkWell(
                              onTap: () {
                                Navigator.of(context).pop();
                                clearButton.call();
                              },
                              child: Text("Clear".tr(), style: AppText.bodyM),
                            ),
                          ],
                        ],
                      ),
                      Expanded(
                        // 👇 هنا نخلي الكونتنت نفسه يستخدم الكنترولر
                        child: contentBuilder(scrollController),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      );
    },
  );
}
