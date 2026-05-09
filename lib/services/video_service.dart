import 'dart:convert';
import 'dart:io';
import 'package:ffmpeg_kit_flutter_new/ffprobe_kit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:clip_squeeze/models/video_model.dart';
import 'package:flutter/foundation.dart';

/// Service responsible for video picking and metadata extraction using FFprobe
class VideoService {
  VideoService._();

  static final VideoService instance = VideoService._();

  final ImagePicker _picker = ImagePicker();

  /// Pick a video from the gallery and return [VideoModel] with metadata
  Future<VideoModel?> pickVideo() async {
    try {
      final XFile? file = await _picker.pickVideo(
        source: ImageSource.gallery,
      );

      if (file == null) return null;

      final videoFile = File(file.path);
      final sizeBytes = await videoFile.length();
      final name = file.path.split('/').last;

      // Extract metadata using FFprobe (much faster and lighter than video_player)
      final session = await FFprobeKit.execute(
        '-v error -show_format -show_streams -of json "${file.path}"',
      );

      final output = await session.getOutput();
      if (output == null || output.isEmpty) return _fallbackModel(file, name, sizeBytes);

      final data = json.decode(output);
      
      // Extract duration
      final format = data['format'] ?? {};
      final durationSeconds = double.tryParse(format['duration']?.toString() ?? '0') ?? 0;
      final duration = Duration(milliseconds: (durationSeconds * 1000).toInt());

      // Extract resolution from the first video stream
      final streams = data['streams'] as List?;
      final videoStream = streams?.firstWhere(
        (s) => s['codec_type'] == 'video',
        orElse: () => null,
      );

      final width = videoStream?['width'] ?? 0;
      final height = videoStream?['height'] ?? 0;
      final resolution = '${width}x$height';

      return VideoModel(
        path: file.path,
        name: name,
        sizeBytes: sizeBytes,
        duration: duration,
        resolution: resolution,
        width: width,
        height: height,
      );
    } catch (e) {
      debugPrint('Error picking video or extracting metadata: $e');
      return null;
    }
  }

  VideoModel _fallbackModel(XFile file, String name, int sizeBytes) {
    return VideoModel(
      path: file.path,
      name: name,
      sizeBytes: sizeBytes,
      duration: Duration.zero,
      resolution: 'Unknown',
      width: 0,
      height: 0,
    );
  }
}
