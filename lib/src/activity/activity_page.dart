import 'package:flutter/material.dart';

import '../../public/widgets/const/publice_list_view.dart';
import '../mic and voice/convert_voice_to_text_widget.dart';
import '../widget/stack_floating_widget.dart';
import 'view/urgent_action_view.dart';
import 'widget/activity_widget.dart';

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StackFloatingWidget(
      floatingWidget: ConvertVoiceToTextWidget(
        textResult: (val) {
          print('val == $val');
        },
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            UrgentActionView(),
            PublicListView<String>(
              shrinkWrap: true,
              primary: false,
              condition: true,
              isLoading: false,
              items: ['', '', '', '', '', ''],
              itemBuilder: (context, item, index) {
                return ActivityWidget();
              },
            ),
          ],
        ),
      ),
    );
  }
}
