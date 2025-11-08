import 'package:flutter/material.dart';

/// Centralized color definitions for the entire application.
///
/// This class provides a single source of truth for all colors used throughout
/// the app, making it easier to maintain consistency and update the color scheme.
/// All colors are organized into logical categories for better readability.
class AppColors {
  /// Private constructor to prevent instantiation.
  /// This class should only be used for accessing static color constants.
  AppColors._();

  // ============================================================================
  // PRIMARY COLORS
  // ============================================================================

  /// Primary brown color used for main UI elements (buttons, stubs, etc.)
  static const Color primaryBrown = Color(0xFFC16B3E);

  /// Secondary brown color used for icons and secondary elements
  static const Color secondaryBrown = Color(0xFF9A5632);

  /// Dark brown color used for text and emphasis
  static const Color darkBrown = Color(0xFF874B2C);

  // ============================================================================
  // BACKGROUND COLORS
  // ============================================================================

  /// Light beige background color for cards and containers
  static const Color lightBeige = Color(0xFFFDF9F7);

  /// Light grey color for dividers and subtle backgrounds
  static const Color lightGrey = Color(0xFFE0E0E0);

  /// White color for backgrounds and text
  static const Color white = Colors.white;

  // ============================================================================
  // TEXT COLORS
  // ============================================================================

  /// Dark grey color for primary text
  static const Color darkGrey = Color(0xFF4B4E4B);

  /// Medium grey color for secondary text
  static const Color mediumGrey = Color(0xFF7D817D);

  /// Grey color for icons and tertiary text
  static const Color grey = Color(0xFF646864);

  /// Darker grey color for emphasized text
  static const Color darkerGrey = Color(0xFF616161);

  /// Black87 color for high-contrast text
  static const Color black87 = Colors.black87;

  // ============================================================================
  // ACCENT COLORS
  // ============================================================================

  /// Dark green color for banners and promotional elements
  static const Color darkGreen = Color(0xFF316836);

  /// Light red color for strikethrough prices and discounts
  static const Color lightRed = Color(0xFFB82B14);

  // ============================================================================
  // UTILITY COLORS
  // ============================================================================

  /// Grey shade 300 for dividers and borders
  static Color get grey300 => Colors.grey.shade300;

  /// Light shadow color with 5% opacity
  static final Color shadowColor = Colors.black.withOpacity(0.05);

  /// Dark shadow color with 10% opacity
  static final Color shadowColorDark = Colors.black.withOpacity(0.1);
}
