import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import '../../public/theme/app_text.dart';

class PubTextStyle extends StatelessWidget {
  const PubTextStyle(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.isHTML = false,
  });
  final String? text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool isHTML;
  @override
  Widget build(BuildContext context) {
    String cleanHtml(String html) {
      return html
          .replaceAll(RegExp(r'<h1[^>]*></h1>'), '')
          .replaceAll(RegExp(r'<p[^>]*></p>'), '')
          .replaceAll('sans-seriffont-size', 'sans-serif;font-size')
          .replaceAll('font-family:";', 'font-family:');
    }

    return isHTML
        ? HtmlWidget(
            cleanHtml(text ?? ''),
            textStyle: style ?? const TextStyle(fontSize: 14, height: 1.6),
          )
        : Text(
            text ?? "",
            style: style ?? AppText.bodyM,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            strutStyle: StrutStyle(height: 1.3, forceStrutHeight: true),
          );
  }
}
