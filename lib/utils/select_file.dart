import 'package:file_picker/file_picker.dart';

class SelectFile {
  static Future<List<PlatformFile>?> pickImages({
    bool allowMultiple = false,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: allowMultiple,
    );
    return result?.files;
  }

  static Future<List<PlatformFile>?> pickPdfs({
    bool allowMultiple = false,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      allowMultiple: allowMultiple,
    );
    return result?.files;
  }

  static Future<List<PlatformFile>?> pickVideos({
    bool allowMultiple = false,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: allowMultiple,
    );
    return result?.files;
  }
}