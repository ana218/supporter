import 'package:flutter/material.dart';
import 'upload_file_widget.dart';

class AddDocHeaderSection extends StatelessWidget {
  const AddDocHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: UploadFileWidget(
        onTap: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('File picker tapped')));
        },
      ),
    );
  }
}
