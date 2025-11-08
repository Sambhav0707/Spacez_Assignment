import 'dart:math' as math;
import 'dart:ui';

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:scapez_assignment/core/theme/app_colors.dart';

// ============================================================================
// COUPON CARD LAYOUT
// ============================================================================

/// A custom coupon card widget with a torn-edge design.
///
/// This widget displays a coupon with:
/// - Left stub showing the discount amount (rotated text)
/// - Right container with coupon details
/// - Vertical dashed line separator between the two sections
///
/// The design mimics a physical coupon with a perforated edge.
class CouponCardLayout extends StatelessWidget {
  const CouponCardLayout({super.key});

  // ========================================================================
  // CONSTANTS
  // ========================================================================

  /// Color for the left stub section
  static const Color leftStubColor = AppColors.primaryBrown;

  /// Background color for the right container
  static const Color rightContainerColor = AppColors.lightBeige;

  /// Background color matching the app's scaffold (for cutout effects)
  static const Color appBackgroundColor = AppColors.lightGrey;

  // ========================================================================
  // DIMENSIONS
  // ========================================================================

  /// Fixed height of the coupon card
  static const double cardHeight = 184.0;

  /// Width of the left stub section
  static const double leftStubWidth = 68.0;

  /// Radius for semicircle cutouts (currently unused)
  static const double cutoutRadius = 10.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: cardHeight,
      margin: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Stack(
        children: [
          // Main card structure with left stub and right container
          _buildCardStructure(),

          // Vertical dashed line separator
          _buildDashedSeparator(),
        ],
      ),
    );
  }

  /// Builds the main card structure with left stub and right content area.
  Widget _buildCardStructure() {
    return ClipRRect(
      child: Row(
        children: [
          // Left stub section with rotated discount amount
          _buildLeftStub(),

          // Right content section with coupon details
          _buildRightContent(),
        ],
      ),
    );
  }

  /// Builds the left stub section displaying the discount amount.
  Widget _buildLeftStub() {
    return Container(
      width: leftStubWidth,
      color: leftStubColor,
      child: Center(
        child: RotatedBox(
          quarterTurns: 3, // Rotates 90 degrees counter-clockwise
          child: Text(
            "₹6,900", // TODO: Replace with actual discount amount from data
            style: TextStyle(
              color: AppColors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the right content section with coupon information.
  Widget _buildRightContent() {
    return Expanded(
      child: Container(
        color: rightContainerColor,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top section: Title and Apply button
              _buildTopSection(),

              const SizedBox(height: 10),

              // Description text
              _buildDescription(),

              const SizedBox(height: 10),

              // Divider
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.lightGrey,
              ),

              const SizedBox(height: 10),

              // Read more link
              _buildReadMore(),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the top section with coupon title and apply button.
  Widget _buildTopSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Coupon title
        const Text(
          "LONGSTAY", // TODO: Replace with actual coupon title from data
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.darkGrey,
          ),
        ),

        // Apply button
        _buildApplyButton(),
      ],
    );
  }

  /// Builds the apply button with icon and text.
  Widget _buildApplyButton() {
    return GestureDetector(
      onTap: () {
        // TODO: Handle apply coupon action
        print("Apply tapped!");
      },
      child: Row(
        children: [
          // Rotated tag icon
          Transform.rotate(
            angle: math.pi / 2, // Rotates 90 degrees
            child: const Icon(
              Icons.sell_outlined,
              color: AppColors.secondaryBrown,
              size: 18,
            ),
          ),
          const SizedBox(width: 4),

          // Apply text
          Text(
            "Apply",
            style: TextStyle(
              color: AppColors.darkBrown,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the description text section.
  Widget _buildDescription() {
    return const Text(
      "15% off when you book for 5 days\nor more and 20% off when you\nbook for 30 days or more.",
      // TODO: Replace with actual description from data
      style: TextStyle(fontSize: 14, color: AppColors.mediumGrey),
    );
  }

  /// Builds the "Read more" link at the bottom.
  Widget _buildReadMore() {
    return GestureDetector(
      onTap: () {
        // TODO: Handle read more action (expand description or navigate)
      },
      child: const Text(
        "Read more",
        style: TextStyle(
          color: AppColors.mediumGrey,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  /// Builds the vertical dashed line separator between stub and content.
  Widget _buildDashedSeparator() {
    return Positioned(
      top: 0,
      bottom: 0,
      left: leftStubWidth, // Position at the seam between stub and content
      child: DottedLine(
        direction: Axis.vertical,
        alignment: WrapAlignment.center,
        lineLength: double.infinity,
        lineThickness: 3.0,
        dashLength: 11.0,
        dashColor: leftStubColor,
        dashRadius: 0.0,
        dashGapLength: 11.0,
        dashGapColor: AppColors.white,
        dashGapRadius: 0.0,
      ),
    );
  }
}

// ============================================================================
// HELPER WIDGETS (Currently Unused)
// ============================================================================

/// A helper widget to draw a custom vertical dashed line.
///
/// This widget uses CustomPaint to draw a dashed line with customizable
/// properties. Currently unused in favor of the DottedLine package.
///
/// TODO: Remove if DottedLine package continues to be used, or use this
/// if custom drawing is needed for better performance.
class VerticalDashedLine extends StatelessWidget {
  /// Color of the dashed line
  final Color color;

  /// Height of each dash segment
  final double dashHeight;

  /// Space between dash segments
  final double dashSpace;

  /// Width/thickness of the line
  final double strokeWidth;

  const VerticalDashedLine({
    super.key,
    this.color = Colors.black,
    this.dashHeight = 4.0,
    this.dashSpace = 4.0,
    this.strokeWidth = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: strokeWidth,
      child: CustomPaint(
        painter: _DashedLinePainter(
          color: color,
          dashHeight: dashHeight,
          dashSpace: dashSpace,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

/// Custom painter for drawing vertical dashed lines.
class _DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashHeight;
  final double dashSpace;
  final double strokeWidth;

  _DashedLinePainter({
    required this.color,
    required this.dashHeight,
    required this.dashSpace,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    double startY = 0;

    // Draw dashes from top to bottom
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
