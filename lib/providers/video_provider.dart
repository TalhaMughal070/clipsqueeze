import 'package:flutter/foundation.dart';
import 'package:clip_squeeze/models/video_model.dart';
import 'package:clip_squeeze/services/thumbnail_service.dart';
import 'package:clip_squeeze/services/video_service.dart';

enum VideoPickState { idle, loading, loaded, error }

/// Provider responsible for video selection and metadata
class VideoProvider extends ChangeNotifier {
  VideoPickState _state = VideoPickState.idle;
  VideoModel? _video;
  String? _thumbnailPath;
  String? _errorMessage;

  VideoPickState get state => _state;
  VideoModel? get video => _video;
  String? get thumbnailPath => _thumbnailPath;
  String? get errorMessage => _errorMessage;
  bool get hasVideo => _video != null;

  Future<bool> pickVideo() async {
    _state = VideoPickState.loading;
    _errorMessage = null;
    notifyListeners();

    final video = await VideoService.instance.pickVideo();

    if (video == null) {
      _state = VideoPickState.idle;
      notifyListeners();
      return false;
    }

    _video = video;
    _thumbnailPath = await ThumbnailService.instance.generateThumbnail(video.path);
    _state = VideoPickState.loaded;
    notifyListeners();
    return true;
  }

  void reset() {
    _state = VideoPickState.idle;
    _video = null;
    _thumbnailPath = null;
    _errorMessage = null;
    notifyListeners();
  }
}
