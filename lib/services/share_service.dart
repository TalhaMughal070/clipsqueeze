import 'package:share_plus/share_plus.dart';

/// Service responsible for sharing videos via system share sheet
class ShareService {
  ShareService._();

  static final ShareService instance = ShareService._();

  /// Share the video file at [path] using system share sheet
  Future<void> shareVideo(String path) async {
    try {
      await Share.shareXFiles(
        [XFile(path)],
        text: 'Compressed with ClipSqueeze 🎬',
      );
    } catch (_) {
      // Share cancelled or failed silently
    }
  }
}
