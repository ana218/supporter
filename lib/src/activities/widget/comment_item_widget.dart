import 'package:flutter/material.dart';

import '../../../../public/theme/app_text.dart';
import '../../../../public/theme/theme.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';
import '../../../../public/widgets/const/publice_list_view.dart';
import '../../../models/activities/comments/comments_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/widgets/const/date_time_format.dart';
import '../../widget/pub_text_style.dart';

class CommentItemWidget extends StatelessWidget {
  const CommentItemWidget({super.key, required this.comments});
  final List<CommentsModel?>? comments;
  @override
  Widget build(BuildContext context) {
    return PublicListView<CommentsModel>(
      shrinkWrap: true,
      primary: false,
      padding: 0,
      condition: comments?.isNotEmpty,
      isLoading: false, //contactsState is OrgLoadingState,
      items: comments ?? [],
      itemBuilder: (BuildContext context, item, int index) {
        return CustomContainerWidget(
          padding: 12,
          borderRadius: 16,
          boxShadow: true,
          child: Column(
            spacing: space5,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PubTextStyle(item?.comment ?? ''),
              PubTextStyle(
                DateTimeFormat.formatDate(
                  item?.createdOn ?? DateTime.now(),
                  format: Strings.dateFormat,
                ),
                style: AppText.labelS,
              ),
            ],
          ),
        );
      },
    );
  }
}
