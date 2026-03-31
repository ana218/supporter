import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

class OpenUrlFun {
  static openUrlWebView({required String? url}) {
    launchUrl(Uri(scheme: 'https', host: url ?? ""));
  }

  static openWhatsApp({required String? phone, String? message = ""}) {
    String url = "whatsapp://send?phone=$phone&text=$message";
    launchUrl(Uri.parse(url));
  }

  static openInstagramApp({required String? profileName}) {
    // String url = 'https://www.instagram.com/nafath_law?igsh=MzRlODBiNWFlZA==';
    String url = "instagram://user?username=$profileName";
    launchUrl(Uri.parse(url));
  }

  static openFaceBookApp({required String? profile}) {
    // String url = 'https://www.instagram.com/nafath_law?igsh=MzRlODBiNWFlZA==';
    // String url = "fb://profile/$profileName";

    launchUrl(Uri.parse(profile!));
  }

  static openGoogleMap({double? lat, double? long, String? link}) {
    String url = "https://www.google.com/maps/search/?api=1&query=$lat,$long";

    // to open inside my app
    // launchUrl(Uri.parse(link ?? url));

    // to open outside my app
    launch(link ?? url);
  }

  static openPhoneNum({required String? phone}) {
    launchUrl(Uri(scheme: 'tel', path: phone ?? ""));
  }

  static openSmsMessage({required String? phone}) {
    launchUrl(Uri(scheme: 'sms', path: phone ?? ""));
  }

  static openEmail({required String? email, String? subject, String? body}) {
    launchUrl(
      Uri(
        scheme: 'mailto',
        path: email ?? "",
        query: 'subject=$subject&body=$body',
      ),
    );
  }

  static openAppStoreGooglePlay({
    required String androidPackage,
    required String iosAppID,
  }) {
    if (Platform.isAndroid || Platform.isIOS) {
      final appId = Platform.isAndroid ? androidPackage : iosAppID;
      final url = Uri.parse(
        Platform.isAndroid
            ? "market://details?id=$appId"
            : "https://apps.apple.com/us/app/servy-p-systems/id$iosAppID",
        // https://apps.apple.com/us/app/servy-p-systems/id6499559416
      );

      launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  // openFile({required String? email}) {
  //   launchUrl(Uri(scheme: 'mailto', path: email));
  // }
}
