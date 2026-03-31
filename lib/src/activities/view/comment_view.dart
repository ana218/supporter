import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../public/shared/strings.dart';
import '../../../../public/theme/theme.dart';
import '../../../../public/widgets/const/custom_button.dart';
import '../../../cubit/activity/activity_cubit.dart';
import '../../../cubit/activity/activity_state.dart';
import '../../../models/activities/comments/comments_model.dart';
import '../../../public/theme/app_text.dart';
import '../../widget/app_form_widget.dart';
import '../../widget/pub_text_style.dart';
import '../widget/comment_item_widget.dart';

class CommentView extends StatelessWidget {
  const CommentView({super.key, this.comments});
  final List<CommentsModel?>? comments;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActivityCubit, ActivityState>(
      listener: (context, state) {},
      builder: (context, stateActivity) {
        final cubit = context.read<ActivityCubit>();
        return Column(
          spacing: space10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PubTextStyle(Strings.comments, style: AppText.bodyL),
            Row(
              spacing: space15,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppFormWidget(
                    minLines: 1,
                    maxLines: 5,
                    hint: Strings.comments,
                    value: stateActivity.comment,
                    onChanged: (val) => cubit.updateData(comment: val),
                  ),
                ),
                CustomButton(
                  width: 50,
                  height: 50,
                  borderRadius: space10,
                  icon: Icon(Icons.send),
                  condation: stateActivity.addCommentLoading,
                  ontap: () => stateActivity.activityType == 1
                      ? cubit.addActivityComment()
                      : cubit.addQcComment(),
                ),
              ],
            ),
            CommentItemWidget(comments: comments),
          ],
        );
      },
    );
  }
}
