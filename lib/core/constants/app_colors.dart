import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color accent = Color(0xFF03DAC6);

  // Background colors - Updated
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;
  static const Color cardBackground = Colors.white;
  static const Color tabBackground = Color(0xFFe7f5fe); // Light blue for tabs
  static const Color appBarCurve = Color(
    0xFFc7e7f2,
  ); // Curved app bar background
  static const Color currentIconColor = Color(
    0xFF80F4FF,
  ); // Lighter cyan for current tab icons (mixed with white)
  static const Color currentCardIconBg = Color(
    0xFFe0eef3,
  ); // Current card icon background

  // Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);

  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFf44336);
  static const Color info = Color(0xFF2196F3);

  // Medicine status colors
  static const Color critical = Color(0xFFf44336);
  static const Color overdue = Color(0xFFFF9800);
  static const Color delayed = Color(0xFFFFC107);
  static const Color reminder = Color(0xFF2196F3);

  // Treatment status colors - More vibrant colors
  static const Color completed = Color(
    0xFF4CAF50,
  ); // More vibrant green for completed
  static const Color ongoing = Color(0xFF2196F3); // Blue for active/ongoing
  static const Color stopped = Color(
    0xFFE53935,
  ); // More vibrant red for stopped
  static const Color missed = Color(0xFFE53935); // Same as stopped
  static const Color allFilter = Color(0xFF182c33); // Dark blue-gray for all

  // Tab colors
  static const Color tabSelected = Color(0xFF2196F3);
  static const Color tabUnselected = Color(0xFF9E9E9E);

  // Border colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFE0E0E0);

  // Missed tab statistics colors
  static const Color missedToday = Color(0xFF9c646a);
  static const Color missedThisWeek = Color(0xFFd39974);
  static const Color missedThisMonth = Color(0xFFabafb2);
  static const Color adherenceGood = Color(0xFF7dc596);
  static const Color adherenceBad = Color(0xFFaf7b7b);

  // Button colors
  static const Color markSkippedBg = Color(0xFFf1f4f6);
  static const Color historyFilterSelected = Color(0xFFc6e7f2);
}
