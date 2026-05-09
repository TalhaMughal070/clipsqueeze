/// Utility for formatting file sizes
class FileSizeFormatter {
  FileSizeFormatter._();

  static String format(int bytes) {
    if (bytes <= 0) return '0 B';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  static String formatMB(int bytes) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  static double toMB(int bytes) {
    return bytes / (1024 * 1024);
  }

  static String savings(int original, int compressed) {
    if (original <= 0) return '0 MB';
    final saved = original - compressed;
    if (saved <= 0) return '0 MB';
    return format(saved);
  }

  static double savingsPercent(int original, int compressed) {
    if (original <= 0) return 0;
    final saved = original - compressed;
    if (saved <= 0) return 0;
    return (saved / original) * 100;
  }
}
