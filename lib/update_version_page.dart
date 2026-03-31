import 'package:flutter/material.dart';
import 'package:upgrader/upgrader.dart';

import 'public/shared/strings.dart';
import 'public/widgets/const/open_url_functions.dart';
import 'src/auth/login_page.dart';
import 'src/nav_bar/nav_bar_page.dart';

class UpdateVersionPage extends StatelessWidget {
  const UpdateVersionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      dialogStyle: UpgradeDialogStyle.cupertino,
      onUpdate: () {
        OpenUrlFun.openAppStoreGooglePlay(
          iosAppID: "",
          androidPackage: "com.app.barq",
        );
        return true;
      },
      // barrierDismissible: true,
      barrierDismissible: false,
      showIgnore: false, // يخفي زر "Ignore"
      showLater: true, // يخفي زر "Later"
      upgrader: Upgrader(
        minAppVersion: '1.0.0',
        durationUntilAlertAgain: const Duration(seconds: 1),
      ),
      child: Strings.userModel != null ? const NavBarPage() : const LoginPage(),
    );
  }
}
