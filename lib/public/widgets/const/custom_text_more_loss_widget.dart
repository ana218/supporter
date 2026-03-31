import 'package:flutter/material.dart';

import '../../shared/publice_fun.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';

class CustomTextMorelossWidget extends StatefulWidget {
  const CustomTextMorelossWidget({super.key, required this.text});

  final String text;

  @override
  State<CustomTextMorelossWidget> createState() =>
      _CustomTextMorelossWidgetState();
}

class _CustomTextMorelossWidgetState extends State<CustomTextMorelossWidget> {
  bool showText = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space5,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(PubFun.capitalFirstLetter('Detalis'), style: AppText.labelS),
        RichText(
          // textAlign: TextAlign.end,
          text: TextSpan(
            text: showText || widget.text.length <= 100
                ? widget.text
                : widget.text.substring(0, widget.text.length - 100),

            style: AppText.bodyS,
            children: widget.text.length < 100
                ? null
                : [
                    WidgetSpan(
                      child: InkWell(
                        onTap: () => setState(() => showText = !showText),
                        child: Text(
                          showText ? ' ... اقل' : ' ... المزيد',
                          style: AppText.titleM,
                        ),
                      ),
                    ),
                  ],
          ),
        ),
      ],
    );
  }
}
