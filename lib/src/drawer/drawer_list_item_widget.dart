import 'package:flutter/material.dart';

import '../../../public/widgets/const/custom_container_widget.dart';
import '../../public/theme/theme.dart';

class DrawerListItemWidget extends StatelessWidget {
  const DrawerListItemWidget({
    super.key,
    this.image,
    required this.title,
    this.icon,
    this.ontap,
    this.endWidget,
  });

  final String? image;
  final String title;
  final IconData? icon;
  final Widget? endWidget;
  final VoidCallback? ontap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomContainerWidget(
          onTap: ontap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // icon != null
                  //     ?
                  Icon(icon, color: Theme.of(context).primaryColor),
                  // : CustomImageWidget(image: image),
                  const SizedBox(width: space15),
                  Text(title, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              endWidget ??
                  SizedBox(
                    width: 9.5,
                    height: 18.5,
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: Theme.of(context).primaryColor,
                      size: space15,
                    ),
                  ),
            ],
          ),
        ),
        const SizedBox(height: space15),
        Divider(height: 1, thickness: 1, color: Theme.of(context).primaryColor),
        const SizedBox(height: space15),
      ],
    );
  }
}
