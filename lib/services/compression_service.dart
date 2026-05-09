import 'dart:async';
import 'dart:io';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/session.dart';
import 'package:ffmpeg_kit_flutter_new/statistics.dart';
import 'package:path_provider/path_provider.dart';
import 'package:clip_squeeze/models/compression_preset.dart';
import 'package:clip_squeeze/models/compression_result.dart';
import 'package:flutter/foundation.dart';

/// Service responsible for video compression using FFmpeg.
/// Uses hardware acceleration where possible, with automatic software fallback.
class CompressionService {
  CompressionService._();
  static final CompressionService instance = CompressionService._();

  Future<CompressionResult?> compress({
    required String inputPath,
    required CompressionPreset preset,
    required int originalSizeBytes,
    required Duration videoDuration,
    required Function(double progress) onProgress,
  }) async {
    final outputPath = await _buildOutputPath(inputPath, preset);

    // First attempt: hardware-accelerated encoding
    debugPrint('[CompressionService] Trying hardware-accelerated encoding...');
    final hwResult = await _runFFmpeg(
      inputPath: inputPath,
      outputPath: outputPath,
      preset: preset,
      originalSizeBytes: originalSizeBytes,
      videoDuration: videoDuration,
      onProgress: onProgress,
      useHardware: true,
    );

    if (hwResult != null) return hwResult;

    // Second attempt: software fallback (libx264) — handles all pixel formats
    debugPrint('[CompressionService] Hardware failed. Falling back to software encoder (libx264)...');
    onProgress(0.0); // Reset progress for retry
    final swResult = await _runFFmpeg(
      inputPath: inputPath,
      outputPath: outputPath,
      preset: preset,
      originalSizeBytes: originalSizeBytes,
      videoDuration: videoDuration,
      onProgress: onProgress,
      useHardware: false,
    );

    return swResult;
  }

  Future<CompressionResult?> _runFFmpeg({
    required String inputPath,
    required String outputPath,
    required CompressionPreset preset,
    required int originalSizeBytes,
    required Duration videoDuration,
    required Function(double progress) onProgress,
    required bool useHardware,
  }) async {
    final completer = Completer<CompressionResult?>();

    // Key fix: use format=yuv420p inside the video filter chain.
    // This forces the pixel format before handing frames to the encoder,
    // which prevents the "gbr / bt709 colorspace" rejection by hardware encoders.
    final String videoFilter = 'scale=-2:${preset.targetHeight},format=yuv420p';

    final String videoCodec = useHardware
        ? (Platform.isAndroid ? 'h264_mediacodec' : 'h264_videotoolbox')
        : 'libx264';

    // For software libx264, add -preset fast for reasonable speed
    final String extraFlags = useHardware ? '' : '-preset fast -crf 23';

    final command =
        '-i "$inputPath" '
        '-vf "$videoFilter" '
        '-c:v $videoCodec '
        '$extraFlags '
        '-b:v ${preset.videoBitrate} '
        '-c:a aac '
        '-b:a ${preset.audioBitrate} '
        '-movflags +faststart '
        '-y "$outputPath"';

    debugPrint('[CompressionService] FFmpeg command: $command');

    try {
      await FFmpegKit.executeAsync(
        command,
        (Session session) async {
          final returnCode = await session.getReturnCode();
          final isSuccess = returnCode != null && returnCode.getValue() == 0;

          if (isSuccess) {
            final outputFile = File(outputPath);
            if (await outputFile.exists()) {
              final compressedSize = await outputFile.length();
              completer.complete(CompressionResult(
                outputPath: outputPath,
                originalSizeBytes: originalSizeBytes,
                compressedSizeBytes: compressedSize,
              ));
            } else {
              debugPrint('[CompressionService] Output file not found after encoding.');
              completer.complete(null);
            }
          } else {
            final logs = await session.getLogs();
            for (final log in logs) {
              debugPrint('FFmpeg Error: ${log.getMessage()}');
            }
            completer.complete(null);
          }
        },
        (log) => debugPrint('[FFmpeg] ${log.getMessage()}'),
        (Statistics stats) {
          if (videoDuration.inMilliseconds > 0) {
            final progress = stats.getTime() / videoDuration.inMilliseconds;
            onProgress(progress.clamp(0.0, 0.99));
          }
        },
      );

      final result = await completer.future;
      if (result != null) onProgress(1.0);
      return result;
    } catch (e) {
      debugPrint('[CompressionService] Exception during FFmpeg execution: $e');
      if (!completer.isCompleted) completer.complete(null);
      return null;
    }
  }

  Future<String> _buildOutputPath(String inputPath, CompressionPreset preset) async {
    final dir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final ext = inputPath.split('.').last;
    return '${dir.path}/clipsqueeze_${preset.resolution}_$timestamp.$ext';
  }
}
