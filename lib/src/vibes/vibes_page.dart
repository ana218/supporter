import 'package:flutter/material.dart';

import '../../public/theme/theme.dart';
import '../../public/widgets/const/publice_list_view.dart';
import '../widget/stack_floating_widget.dart';

class VibesPage extends StatelessWidget {
  const VibesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StackFloatingWidget(
      child: PublicListView<String>(
        padding: space15,
        shrinkWrap: true,
        primary: false,
        condition: true,
        isLoading: false,
        items: [''],
        itemBuilder: (BuildContext context, item, int index) {
          return FinancialWidget(item: item);
        },
      ),
    );
  }
}
