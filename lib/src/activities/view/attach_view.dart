import 'package:flutter/material.dart';

import '../../../models/activities/attach/attach_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/attachment/attach_result_list_widget.dart';
import '../../widget/pub_text_style.dart';

class AttachView extends StatelessWidget {
  const AttachView({super.key, this.attachList});
  final List<AttachActivityModel?>? attachList;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PubTextStyle(Strings.attach, style: AppText.bodyL),
        AttachResultListWidget<String>(
          imageFileList:
              attachList?.map((e) => e?.fileName ?? '').toList() ?? [],
        ),
      ],
    );
  }
}
