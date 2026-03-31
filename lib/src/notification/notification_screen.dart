import 'package:flutter/material.dart';

import '../../public/shared/strings.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/publice_list_view.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import 'widget/notivication_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      appBar: CustomAppBar(title: Strings.notification),
      body: PublicListView<String>(
        condition: true, // stateSettings.notifications?.isNotEmpty,
        isLoading: true, // stateSettings.notificationsLoading,
        // onRefresh: () => cubitSettings.getNotifications(),
        // callInfiniteScroll: () => cubitSettings.getNotifications(),
        // items: stateSettings.notifications ?? [],
        items: [],
        itemBuilder: (BuildContext context, item, int index) {
          return NotivicationWidget();
        },
      ),
    );
  }
}
