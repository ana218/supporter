import 'package:flutter/material.dart';
import 'package:supporter/public/theme/theme.dart';

import '../../../../public/theme/app_colors.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../../public/routes/routes.dart';
import '../../public/widgets/const/custom_tab_bar_widget.dart';
import '../../public/widgets/const/navigation.dart';
import '../widget/stack_floating_widget.dart';
import 'widgets/document_widget.dart';

class DocsPage extends StatelessWidget {
  const DocsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> _docs = [
      {
        'title': "Sherif — Passport",
        'subtitle': "Passport",
        'date': "2026-03-15",
        'status': "Expiring Soon",
        'icon': const Icon(Icons.flight, color: Colors.blueAccent),
      },
      {
        'title': "Toyota — Car Insurance",
        'subtitle': "Car Insurance",
        'date': "2026-04-01",
        'status': "Expiring Soon",
        'icon': const Icon(Icons.directions_car, color: Colors.blueAccent),
      },
      {
        'title': "Nadia — National ID",
        'subtitle': "National ID",
        'date': "2028-01-01",
        'status': "Valid",
        'icon': Icon(Icons.branding_watermark, color: AppColors.grey),
      },
      {
        'title': "Sherif — Driver License",
        'subtitle': "Driver's License",
        'date': "2025-06-01",
        'status': "Expired",
        'icon': Icon(Icons.directions_car, color: AppColors.red),
      },
      {
        'title': "Home Insurance",
        'subtitle': "Home Insurance",
        'date': "2026-12-31",
        'status': "Valid",
        'icon': const Icon(Icons.home, color: Colors.greenAccent),
      },
      {
        'title': "Omar — School ID",
        'subtitle': "Custom",
        'date': "2026-06-30",
        'status': "Valid",
        'icon': const Icon(Icons.description, color: Colors.white),
      },
    ];

    return StackFloatingWidget(
      onTapFloating: () => Navigation.push(context, AppRoutes.addDoc),
      child: CustomTabBarWidget(
        margin: EdgeInsets.all(space15),
        fullWeight: true,
        length: 4,
        tabs: ["ALL", "Expiring Soon", "Valid", "Expired"],
        children: ["ALL", "Expiring Soon", "Valid", "Expired"]
            .map(
              (e) => PublicListView<Map<String, dynamic>>(
                shrinkWrap: false,
                primary: false,
                isLoading: false,
                condition: true,
                items: e == 'ALL'
                    ? _docs
                    : _docs.where((item) => item['status'] == e).toList(),
                itemBuilder: (context, item, index) {
                  return DocumentWidget(
                    icon: item?['icon'],
                    title: item?['title'],
                    subtitle: item?['subtitle'],
                    date: item?['date'],
                    status: item?['status'],
                  );
                },
              ),
            )
            .toList(),
      ),
    );
  }
}
