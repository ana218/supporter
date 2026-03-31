import 'package:flutter/material.dart';

import '../../../../src/widget/custom_icon_wigdet.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text.dart';
import '../../../theme/theme.dart';
import '../custom_container_widget.dart';
import 'attachment_helper.dart';

class AttachBottomSheetWidget extends StatefulWidget {
  const AttachBottomSheetWidget({
    super.key,
    this.scrollController,
    this.onAttachmentPicked,
    this.onMultiplePicked,
    this.returnType = AttachReturnType.file,
    this.attachmentType = AttachmentType.image,
    this.maxWidth,
    this.maxHeight,
    this.quality,
    this.showCamera = true,
    this.showGallery = true,
    this.showFile = true,
    this.showMulti = true,
    this.showAvatar = false,
  });
  final ScrollController? scrollController;

  /// Callback عند اختيار مرفق واحد
  final Function(dynamic result)? onAttachmentPicked;

  /// Callback عند اختيار مرفقات متعددة
  final Function(List<dynamic> results)? onMultiplePicked;

  /// شكل الإرجاع
  final AttachReturnType returnType;

  /// نوع المرفق (صورة - فيديو - أي ملف)
  final AttachmentType attachmentType;

  /// تحكم في الحجم والجودة
  final double? maxWidth;
  final double? maxHeight;
  final int? quality;
  final bool showCamera;
  final bool showGallery;
  final bool showFile;
  final bool showMulti;
  final bool showAvatar;

  @override
  State<AttachBottomSheetWidget> createState() =>
      _AttachBottomSheetWidgetState();
}

class _AttachBottomSheetWidgetState extends State<AttachBottomSheetWidget> {
  Future<void> _pick(AttachmentSource source) async {
    final result = await AttachmentHelper.pickAttachment(
      source: source,
      type: widget.attachmentType,
      returnType: widget.returnType,
      maxHeight: widget.maxHeight ?? 800,
      maxWidth: widget.maxWidth ?? 800,
      quality: widget.quality,
    );

    if (result != null) widget.onAttachmentPicked?.call(result);
    Navigator.of(context).pop();
  }

  Future<void> _pickMulti() async {
    final results = await AttachmentHelper.pickMultipleAttachments(
      type: widget.attachmentType,
      returnType: widget.returnType,
      maxHeight: widget.maxHeight,
      maxWidth: widget.maxWidth,
      quality: widget.quality,
    );

    if (results.isNotEmpty) widget.onMultiplePicked?.call(results);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      child: Center(
        child: Wrap(
          spacing: space15,
          runSpacing: space15,
          children: [
            if (widget.showCamera)
              attachButtonWidget(
                text: "Camera",
                icon: Icons.camera_alt_outlined,
                iconColor: AppColors.app,
                onTap: () => _pick(AttachmentSource.camera),
              ),
            if (widget.showGallery)
              attachButtonWidget(
                text: "Gallery",
                icon: Icons.image_outlined,
                iconColor: AppColors.teal,
                onTap: () => _pick(AttachmentSource.gallery),
              ),
            if (widget.showFile)
              attachButtonWidget(
                text: "File",
                icon: Icons.file_open_outlined,
                iconColor: AppColors.brown,
                onTap: () => _pick(AttachmentSource.file),
              ),
            if (widget.showMulti)
              attachButtonWidget(
                text: "Multi",
                icon: Icons.collections_outlined,
                iconColor: AppColors.pink,
                onTap: _pickMulti,
              ),
            // if (widget.showAvatar)
            //   attachButtonWidget(
            //     text: "Avatar",
            //     icon: Icons.sentiment_very_satisfied_sharp,
            //     iconColor: AppColors.blue,
            //     onTap: () {
            //       Navigator.of(context).pop();
            //       Navigation.push(context, AppRoutes.customizeAvatar);
            //     },
            //   ),
          ],
        ),
      ),
    );
  }

  Widget attachButtonWidget({
    required String text,
    required IconData icon,
    required Function() onTap,
    Color? iconColor,
    TextStyle? textStyle,
  }) {
    return CustomContainerWidget(
      width: 110,
      // height: 80,
      onTap: onTap,
      child: Column(
        spacing: space10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWigdet(icon: icon, color: iconColor ?? AppColors.app),
          Text(text, style: textStyle ?? AppText.bodyM),
        ],
      ),
    );
  }
}
