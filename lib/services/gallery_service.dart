import 'package:gal/gal.dart';

/// Service responsible for saving videos to the device gallery
class GalleryService {
  GalleryService._();

  static final GalleryService instance = GalleryService._();

  /// Save the video at [path] to the device gallery under "ClipSqueeze" album
  Future<bool> saveToGallery(String path) async {
    try {
      await Gal.putVideo(path, album: 'ClipSqueeze');
      return true;
    } catch (_) {
      return false;
    }
  }
}
