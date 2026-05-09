import 'package:flutter/foundation.dart';
import 'package:clip_squeeze/models/compression_preset.dart';
import 'package:clip_squeeze/models/compression_result.dart';
import 'package:clip_squeeze/models/video_model.dart';
import 'package:clip_squeeze/services/compression_service.dart';
import 'package:clip_squeeze/services/gallery_service.dart';
import 'package:clip_squeeze/services/share_service.dart';

enum CompressionState { idle, compressing, success, error }

/// Provider responsible for compression logic, progress, and result handling
class CompressionProvider extends ChangeNotifier {
  CompressionState _state = CompressionState.idle;
  CompressionPreset _selectedPreset = CompressionPreset.all[0];
  double _progress = 0.0;
  CompressionResult? _result;
  String? _errorMessage;
  bool _isSaving = false;
  bool _isSharing = false;

  CompressionState get state => _state;
  CompressionPreset get selectedPreset => _selectedPreset;
  double get progress => _progress;
  CompressionResult? get result => _result;
  String? get errorMessage => _errorMessage;
  bool get isSaving => _isSaving;
  bool get isSharing => _isSharing;
  bool get isCompressing => _state == CompressionState.compressing;
  bool get hasResult => _result != null;

  void selectPreset(CompressionPreset preset) {
    _selectedPreset = preset;
    notifyListeners();
  }

  Future<bool> compress(VideoModel video) async {
    _state = CompressionState.compressing;
    _progress = 0.0;
    _result = null;
    _errorMessage = null;
    notifyListeners();

    final result = await CompressionService.instance.compress(
      inputPath: video.path,
      preset: _selectedPreset,
      originalSizeBytes: video.sizeBytes,
      videoDuration: video.duration,
      onProgress: (p) {
        _progress = p;
        notifyListeners();
      },
    );

    if (result == null) {
      _state = CompressionState.error;
      _errorMessage = 'Compression failed. Try again.';
      notifyListeners();
      return false;
    }

    _result = result;
    _state = CompressionState.success;
    notifyListeners();
    return true;
  }

  Future<bool> saveToGallery() async {
    if (_result == null) return false;
    _isSaving = true;
    notifyListeners();
    final success = await GalleryService.instance.saveToGallery(_result!.outputPath);
    _isSaving = false;
    notifyListeners();
    return success;
  }

  Future<void> shareVideo() async {
    if (_result == null) return;
    _isSharing = true;
    notifyListeners();
    await ShareService.instance.shareVideo(_result!.outputPath);
    _isSharing = false;
    notifyListeners();
  }

  void reset() {
    _state = CompressionState.idle;
    _progress = 0.0;
    _result = null;
    _errorMessage = null;
    _isSaving = false;
    _isSharing = false;
    _selectedPreset = CompressionPreset.all[0];
    notifyListeners();
  }
}
