import 'dart:io';
import 'package:flutter/material.dart';

import '../../../theme/theme.dart';
import '../custom_container_widget.dart';
import '../custom_image_widget.dart';
import '../publice_list_view.dart';

class AttachResultListWidget<T> extends StatefulWidget {
  const AttachResultListWidget({
    super.key,
    required this.imageFileList,
    this.onCancelTap,
    this.width,
    this.height,
    this.file,
    this.attachName,
    this.showClose = false,
    this.shrinkWrap = true,
    this.primary = false,
  });

  final String? attachName;
  final File? file;
  final double? width;
  final double? height;
  final VoidCallback? onCancelTap;
  final bool showClose;
  final bool shrinkWrap;
  final bool? primary;
  final List<T> imageFileList;

  @override
  State<AttachResultListWidget> createState() =>
      _AttachResultListWidgetState<T>();
}

class _AttachResultListWidgetState<T> extends State<AttachResultListWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return PublicListView<T>(
      padding: 0,
      shrinkWrap: widget.shrinkWrap,
      primary: widget.primary,
      isGridView: true,
      gridMaxCross: 150,
      gridAspectRatio: 1.1,
      rowItemCount: 3,
      mainAxisSpacing: space10,
      crossAxisSpacing: space10,
      condition: widget.imageFileList.isNotEmpty,
      isLoading: false,
      items: widget.imageFileList,
      itemBuilder: (BuildContext context, item, int index) {
        return CustomImageWidget(
          // file: item as File,
          image: item as String,
          boxShadow: true,
          borderRadius: space5,
          width: double.infinity,
          height: double.infinity,
          stackWidget: !widget.showClose
              ? null
              : InkWell(
                  onTap: widget.onCancelTap,
                  child: CustomContainerWidget(
                    onTap: () =>
                        setState(() => widget.imageFileList.removeAt(index)),
                    height: space20,
                    width: space20,
                    color: Colors.red,
                    borderRadius: 2,
                    padding: 0,
                    child: const Icon(
                      Icons.close,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
        );
      },
    );
  }
}
