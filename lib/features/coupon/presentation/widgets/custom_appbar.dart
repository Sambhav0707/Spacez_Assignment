import 'package:flutter/material.dart';
import 'package:scapez_assignment/core/theme/app_colors.dart';

// ============================================================================
// CUSTOM APP BAR
// ============================================================================

/// A custom app bar widget with logo, menu, and optional back button with title.
///
/// This widget provides:
/// - Logo on the left (tappable)
/// - Menu icon on the right (tappable)
/// - Optional back button and title section (when showBackButton is true)
/// - Shadow effect for depth
/// - SafeArea handling for notched devices
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  // ========================================================================
  // PROPERTIES
  // ========================================================================

  /// Callback when logo is tapped
  final VoidCallback? onLogoTap;

  /// Callback when menu icon is tapped
  final VoidCallback? onMenuTap;

  /// Callback when back button is tapped
  final VoidCallback? onBackTap;

  /// Title text to display (shown when showBackButton is true)
  final String? title;

  /// Whether to show the back button and title section
  final bool showBackButton;

  // ========================================================================
  // CONSTANTS
  // ========================================================================

  /// Height of the main app bar row (logo + menu)
  static const double _mainRowHeight = 56.0;

  /// Height of the title section (back button + title)
  static const double _titleSectionHeight = 68.0;

  /// Height of the divider between sections
  static const double _dividerHeight = 1.0;

  /// Total height when back button and title are shown
  static const double _fullHeight = 150.0; // 56 + 1 + 68 + padding

  const CustomAppBar({
    Key? key,
    this.onLogoTap,
    this.onMenuTap,
    this.onBackTap,
    this.title,
    this.showBackButton = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _buildDecoration(),
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Main row with logo and menu
            _buildMainRow(),

            // Divider (only shown when back button is visible)
            if (showBackButton && title != null) _buildDivider(),

            // Title section with back button (only shown when enabled)
            if (showBackButton && title != null) _buildTitleSection(context),
          ],
        ),
      ),
    );
  }

  /// Builds the decoration with background color and shadow.
  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: AppColors.white,
      boxShadow: [
        BoxShadow(
          color: AppColors.shadowColor,
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  /// Builds the main row with logo and menu icon.
  Widget _buildMainRow() {
    return SizedBox(
      height: _mainRowHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo (left side)
            _buildLogo(),

            // Menu icon (right side)
            _buildMenuIcon(),
          ],
        ),
      ),
    );
  }

  /// Builds the logo widget with tap handler.
  Widget _buildLogo() {
    return GestureDetector(
      onTap: onLogoTap,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset("assets/logo.png"),
      ),
    );
  }

  /// Builds the menu icon widget with tap handler.
  Widget _buildMenuIcon() {
    return GestureDetector(
      onTap: onMenuTap,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        child: const Icon(
          Icons.menu,
          color: AppColors.secondaryBrown,
          size: 28,
        ),
      ),
    );
  }

  /// Builds the divider between main row and title section.
  Widget _buildDivider() {
    return Container(height: _dividerHeight, color: AppColors.grey300);
  }

  /// Builds the title section with back button and title text.
  Widget _buildTitleSection(BuildContext context) {
    return SizedBox(
      height: _titleSectionHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          children: [
            // Back button
            _buildBackButton(context),

            const SizedBox(width: 12),

            // Title text
            _buildTitleText(),
          ],
        ),
      ),
    );
  }

  /// Builds the back button with icon.
  Widget _buildBackButton(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back, color: AppColors.grey, size: 24),
      onPressed: onBackTap ?? () => Navigator.of(context).pop(),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
    );
  }

  /// Builds the title text widget.
  Widget _buildTitleText() {
    return Text(
      title!,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.black87,
      ),
    );
  }

  @override
  Size get preferredSize => showBackButton && title != null
      ? const Size.fromHeight(_fullHeight)
      : const Size.fromHeight(_mainRowHeight);
}
