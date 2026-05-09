import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:path_provider/path_provider.dart';

/// Service responsible for generating video thumbnails
class ThumbnailService {
  ThumbnailService._();

  static final ThumbnailService instance = ThumbnailService._();

  /// Generate a thumbnail for the video at [videoPath]
  /// Returns the thumbnail file path or null on failure
  Future<String?> generateThumbnail(String videoPath) async {
    try {
      final dir = await getTemporaryDirectory();
      final thumbPath = await VideoThumbnail.thumbnailFile(
        video: videoPath,
        thumbnailPath: dir.path,
        imageFormat: ImageFormat.JPEG,
        maxHeight: 400,
        quality: 80,
      );
      return thumbPath;
    } catch (_) {
      return null;
    }
  }
}
