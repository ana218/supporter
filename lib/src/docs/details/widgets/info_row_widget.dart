import 'package:flutter/material.dart';

import '../../../../public/theme/app_text.dart';

class InfoRowWidget extends StatelessWidget {
  const InfoRowWidget({super.key, required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: Text(title, style: AppText.greyS)),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: AppText.bodyM.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
