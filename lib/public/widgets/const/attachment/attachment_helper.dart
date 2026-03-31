import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

/// أنواع الرجوع
enum AttachReturnType { file, xfile, base64, bytes }

/// مصدر المرفق
enum AttachmentSource { camera, gallery, file }

/// نوع المرفق
enum AttachmentType { image, video, any }

class PermissionService {
  static Future<bool> _handlePermission(Permission permission) async {
    var status = await permission.status;

    if (status.isGranted) return true;

    if (status.isDenied) {
      // نطلبها تاني
      status = await permission.request();
      return status.isGranted;
    }

    if (status.isPermanentlyDenied) {
      // افتح الإعدادات عشان المستخدم يدي الصلاحية
      await openAppSettings();
      return false;
    }

    return false;
  }

  static Future<bool> requestCameraPermission() async {
    return _handlePermission(Permission.camera);
  }

  static Future<bool> requestStoragePermission() async {
    return _handlePermission(Permission.storage);
  }

  static Future<bool> requestPhotosPermission() async {
    return _handlePermission(Permission.photos);
  }
}

class AttachmentHelper {
  static final ImagePicker _picker = ImagePicker();

  /// Pick single attachment
  static Future<dynamic> pickAttachment({
    required AttachmentSource source,
    AttachmentType type = AttachmentType.image,
    AttachReturnType returnType = AttachReturnType.file,
    double? maxWidth,
    double? maxHeight,
    int? quality,
  }) async {
    try {
      XFile? pickedFile;

      if (source == AttachmentSource.camera ||
          source == AttachmentSource.gallery) {
        // check permission
        // if (source == AttachmentSource.camera) {
        //   bool granted = await PermissionService.requestCameraPermission();
        //   if (!granted) return null;
        // } else {
        //   bool granted = await PermissionService.requestPhotosPermission();
        //   if (!granted) return null;
        // }

        // camera/gallery
        if (type == AttachmentType.image) {
          pickedFile = await _picker.pickImage(
            source: source == AttachmentSource.camera
                ? ImageSource.camera
                : ImageSource.gallery,
            maxWidth: maxWidth,
            maxHeight: maxHeight,
            imageQuality: quality,
          );
        } else if (type == AttachmentType.video) {
          pickedFile = await _picker.pickVideo(
            source: source == AttachmentSource.camera
                ? ImageSource.camera
                : ImageSource.gallery,
            maxDuration: const Duration(minutes: 5),
          );
        }
      } else if (source == AttachmentSource.file) {
        // storage permission
        // bool granted = await PermissionService.requestStoragePermission();
        // if (!granted) return null;

        // file picker
        final result = await FilePicker.platform.pickFiles(
          type: type == AttachmentType.any ? FileType.any : FileType.custom,
          allowedExtensions: type == AttachmentType.image
              ? ['jpg', 'jpeg', 'png']
              : type == AttachmentType.video
              ? ['mp4', 'mov', 'avi']
              : ['pdf', 'doc', 'docx', 'xls', 'xlsx'],
        );

        if (result != null && result.files.single.path != null) {
          pickedFile = XFile(result.files.single.path!);
        }
      }

      if (pickedFile == null) return null;

      switch (returnType) {
        case AttachReturnType.file:
          return File(pickedFile.path);
        case AttachReturnType.xfile:
          return pickedFile;
        case AttachReturnType.bytes:
          return await pickedFile.readAsBytes();
        case AttachReturnType.base64:
          Uint8List bytes = await pickedFile.readAsBytes();
          return base64Encode(bytes);
      }
    } on PlatformException catch (e) {
      print("Failed to pick attachment: $e");
      return null;
    }
  }

  /// Pick multiple attachments
  static Future<List<dynamic>> pickMultipleAttachments({
    AttachmentType type = AttachmentType.image,
    AttachReturnType returnType = AttachReturnType.file,
    double? maxWidth,
    double? maxHeight,
    int? quality,
  }) async {
    try {
      List<XFile> pickedFiles = [];

      if (type == AttachmentType.image) {
        // bool granted = await PermissionService.requestPhotosPermission();
        // if (!granted) return [];

        pickedFiles = await _picker.pickMultiImage(
          maxWidth: maxWidth,
          maxHeight: maxHeight,
          imageQuality: quality,
        );
      } else if (type == AttachmentType.any) {
        // bool granted = await PermissionService.requestStoragePermission();
        // if (!granted) return [];

        final result = await FilePicker.platform.pickFiles(
          allowMultiple: true,
          type: FileType.any,
        );
        if (result != null) {
          pickedFiles = result.paths
              .whereType<String>()
              .map((p) => XFile(p))
              .toList();
        }
      } else if (type == AttachmentType.video) {
        // bool granted = await PermissionService.requestPhotosPermission();
        // if (!granted) return [];

        final video = await _picker.pickVideo(source: ImageSource.gallery);
        if (video != null) pickedFiles = [video];
      }

      if (pickedFiles.isEmpty) return [];

      List<dynamic> results = [];
      for (var file in pickedFiles) {
        switch (returnType) {
          case AttachReturnType.file:
            results.add(File(file.path));
            break;
          case AttachReturnType.xfile:
            results.add(file);
            break;
          case AttachReturnType.bytes:
            results.add(await file.readAsBytes());
            break;
          case AttachReturnType.base64:
            Uint8List bytes = await file.readAsBytes();
            results.add(base64Encode(bytes));
            break;
        }
      }

      return results;
    } on PlatformException catch (e) {
      print("Failed to pick multiple attachments: $e");
      return [];
    }
  }
}
