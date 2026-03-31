import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';

class DropMenuWidget<T> extends StatefulWidget {
  const DropMenuWidget({
    super.key,
    this.text,
    this.icon,
    required this.itemList,
    this.listIcon,
    this.newValue,
  });

  final String? text;
  final IconData? icon;
  final List<T> itemList;
  final List<IconData?>? listIcon;
  final Function(int index, T)? newValue;

  @override
  State<DropMenuWidget<T>> createState() => _DropMenuWidgetState<T>();
}

class _DropMenuWidgetState<T> extends State<DropMenuWidget<T>> {
  // T? v;

  // @override
  // void didChangeDependencies() {
  //   // TODO: implement didChangeDependencies
  //   v = widget.resetV == true ? null : v;
  //   super.didChangeDependencies();
  // }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      color: AppColors.bg,
      borderRadius: BorderRadius.circular(100),
      child: Row(
        children: [
          if (widget.text != null) ...[
            Text(widget.text!, style: AppText.titleM),
          ],
          Icon(widget.icon ?? Icons.more_vert_rounded, color: AppColors.app),
        ],
      ),
      onSelected: (newValue) {
        final int index = widget.itemList.indexOf(newValue);
        widget.newValue?.call(index, newValue);
        // setState(() {
        //   // v = newValue;
        //   widget.newValue?.call(index, newValue);
        // });
      },
      itemBuilder: (context) => widget.itemList
          .map(
            (item) => PopupMenuItem<T>(
              enabled: true,
              value: item,
              height: space20,
              padding: EdgeInsets.all(space5),
              child: Column(
                spacing: space10,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row(
                  //   children: [
                  //     // Icon(widget.listIcon[item],
                  //     //     color: AppColors.app(context)),
                  //     Flexible(child: Text(item ?? "", style: AppText.bodyS)),
                  //   ],
                  // ),
                  item as Widget,
                  if (widget.itemList.last != item) ...[
                    Divider(height: 1, thickness: 1, color: AppColors.grey1),
                  ],
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
