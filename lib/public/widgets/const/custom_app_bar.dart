import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../src/notification/widget/notification_appbar_icon_widget.dart';
import '../../../src/widget/pub_text_style.dart';
import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import '../../shared/publice_fun.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.subTitle,
    this.image,
    this.ishome = false,
    this.showNotification = true,
  });

  final String? image;
  final String? title;
  final String? subTitle;
  final bool ishome;
  final bool showNotification;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Platform.isIOS
            ? Brightness.light
            : Brightness.dark,
        statusBarBrightness: Platform.isIOS
            ? Strings.darkMode
                  ? Brightness.dark
                  : Brightness.light
            : Brightness.dark,
      ),
      title: PubTextStyle(
        PubFun.capitalFirstLetter(title ?? ''),
        style: AppText.bodyB,
      ),
      centerTitle: ishome || image != null ? false : true,
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      excludeHeaderSemantics: false,
      automaticallyImplyLeading: false,
      shadowColor: Colors.transparent,
      iconTheme: IconThemeData(
        color: Strings.darkMode ? AppColors.whiteColor : AppColors.app,
      ),
      titleSpacing: ModalRoute.of(context)!.canPop ? -5 : 10,
      // leadingWidth: 170,
      leading: ModalRoute.of(context)!.canPop
          ? InkWell(
              onTap: () => Navigator.pop(context, true),
              child: Icon(Icons.reply_rounded),
            )
          : Builder(
              builder: (context) => InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: Icon(Icons.menu, color: AppColors.black),
              ),
            ),
      // AvatarWidget(avatarSize: 30, showEdit: false),
      actions: [
        // if (showNotification) ...[NotificationAppbarIconWidget()],
        SizedBox(width: space10),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
