import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';

void bottomSheetWidget(
  BuildContext context,
  String title,
  Widget Function(ScrollController scrollController) contentBuilder, {
  bool showClearButton = false,
  double? minHeight,
  double? maxHeight,
  Color? color,
  double? padding,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          return CustomContainerWidget(
            padding: 0,
            marginType: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: DraggableScrollableSheet(
              expand: false,
              initialChildSize: minHeight ?? 0.3,
              minChildSize: minHeight ?? 0.3,
              maxChildSize: maxHeight ?? 0.5,
              builder: (context, scrollController) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: space15,
                        top: space15,
                        right: space15,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(title, style: AppText.bodyL),
                          if (showClearButton) ...[
                            InkWell(
                              onTap: () => Navigator.of(context).pop(),
                              child: Text("Clear".tr(), style: AppText.bodyL),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Expanded(child: contentBuilder(scrollController)),
                  ],
                );
              },
            ),
          );
        },
      );
    },
  );
}
