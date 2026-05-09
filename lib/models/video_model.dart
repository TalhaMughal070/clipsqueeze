/// Model representing a picked video file
class VideoModel {
  final String path;
  final String name;
  final int sizeBytes;
  final Duration duration;
  final String resolution;
  final int width;
  final int height;

  const VideoModel({
    required this.path,
    required this.name,
    required this.sizeBytes,
    required this.duration,
    required this.resolution,
    required this.width,
    required this.height,
  });

  VideoModel copyWith({
    String? path,
    String? name,
    int? sizeBytes,
    Duration? duration,
    String? resolution,
    int? width,
    int? height,
  }) {
    return VideoModel(
      path: path ?? this.path,
      name: name ?? this.name,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      duration: duration ?? this.duration,
      resolution: resolution ?? this.resolution,
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }
}
