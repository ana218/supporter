import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/const/custom_container_widget.dart';

class ConvertVoiceToTextWidget extends StatefulWidget {
  const ConvertVoiceToTextWidget({super.key, required this.textResult});
  final void Function(String) textResult;
  @override
  State<ConvertVoiceToTextWidget> createState() =>
      _ConvertVoiceToTextWidgetState();
}

class _ConvertVoiceToTextWidgetState extends State<ConvertVoiceToTextWidget> {
  SpeechToText voiceText = SpeechToText();
  bool speechEnabled = false;
  String convertedText = '';

  @override
  void initState() {
    super.initState();
    initSpeech();
  }

  void initSpeech() async {
    // var status = await Permission.microphone.request();

    // if (status.isGranted) {
    //   speechEnabled = await voiceText.initialize();
    // } else {
    //   speechEnabled = false;
    // }

    try {
      var status = await Permission.microphone.request();

      if (status.isGranted) {
        speechEnabled = await voiceText.initialize();
      } else {
        speechEnabled = false;
      }
    } catch (e) {
      print("ERROR: $e");
    }

    setState(() {});
  }

  void startListening() async {
    if (!speechEnabled) return;
    setState(() => convertedText = '');
    await voiceText.listen(
      localeId: 'ar-EG',
      listenMode: ListenMode.dictation, // 🔥 مهم جدًا
      partialResults: true,
      cancelOnError: true,
      listenFor: Duration(minutes: 2),
      pauseFor: Duration(seconds: 30),
      onResult: (result) {
        setState(() {
          convertedText = result.recognizedWords;
        });
      },
    );
  }

  void stopListening() async {
    await voiceText.stop();
  }

  @override
  void dispose() {
    voiceText.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CustomContainerWidget(
          color: voiceText.isNotListening ? AppColors.grey : AppColors.app,
          onTap: voiceText.isNotListening ? startListening : stopListening,
          child: Icon(
            voiceText.isNotListening ? Icons.mic_off : Icons.mic,
            color: voiceText.isNotListening ? AppColors.black : AppColors.white,
          ),
        ),
        if (convertedText.isNotEmpty) ...[
          CustomContainerWidget(
            color: AppColors.bgColorDark.withValues(alpha: .9),
          ),
          Center(
            child: CustomContainerWidget(
              color: AppColors.white.withValues(alpha: 0.8),
              child: Column(
                spacing: space15,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(convertedText, style: TextStyle(color: AppColors.black)),
                  Row(
                    spacing: space15,
                    children: [
                      CustomButton(
                        width: 70,
                        height: 40,
                        text: Strings.cancel,
                        ontap: () => setState(() => convertedText = ''),
                      ),
                      CustomButton(
                        width: 70,
                        height: 40,
                        text: Strings.save,
                        ontap: () {
                          widget.textResult.call(convertedText);
                          setState(() => convertedText = '');
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
