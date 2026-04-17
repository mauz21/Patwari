import 'package:intl/intl.dart';

/// Utility helpers for formatting, CNIC masking, and RTL support.
class AppFormatters {
  AppFormatters._();

  /// Format amount as "PKR X,XXX,XXX"
  static String formatPkr(num amount) {
    final formatter = NumberFormat('#,##0', 'en_US');
    return 'PKR ${formatter.format(amount)}';
  }

  /// Format compact number: 4200000 → "4.2M"
  static String formatCompact(num value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(0)}K';
    }
    return value.toString();
  }

  /// Mask CNIC: "35202-1234567-1" → "35202-*******-1"
  static String maskCnic(String cnic) {
    final cleaned = cnic.replaceAll('-', '');
    if (cleaned.length != 13) return cnic;
    return '${cleaned.substring(0, 5)}-*******-${cleaned.substring(12)}';
  }

  /// Format date as "dd MMM yyyy"
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  /// Format relative time: "2 hours ago", "3 days ago"
  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return DateFormat('dd MMM').format(dateTime);
  }

  /// Format transaction reference ID: "FR-2024-001234"
  static String formatRefId(String id) {
    if (id.length > 12) return id.substring(0, 12).toUpperCase();
    return id.toUpperCase();
  }
}
