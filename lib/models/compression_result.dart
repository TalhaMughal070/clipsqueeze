/// Model representing the result of a compression operation
class CompressionResult {
  final String outputPath;
  final int originalSizeBytes;
  final int compressedSizeBytes;

  const CompressionResult({
    required this.outputPath,
    required this.originalSizeBytes,
    required this.compressedSizeBytes,
  });

  int get savedBytes => originalSizeBytes - compressedSizeBytes;

  double get savedPercent {
    if (originalSizeBytes <= 0) return 0;
    return (savedBytes / originalSizeBytes) * 100;
  }
}
