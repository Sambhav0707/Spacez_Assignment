import 'package:flutter/material.dart';
import 'package:scapez_assignment/core/theme/app_colors.dart';

// ============================================================================
// RESERVE BOTTOM BAR
// ============================================================================

/// A bottom navigation bar widget displaying reservation details and action button.
///
/// This widget consists of two sections:
/// 1. Green promotional banner at the top
/// 2. Main reservation bar with pricing info and reserve button
///
/// The bar is designed to stay fixed at the bottom of the screen and includes
/// SafeArea handling for devices with system navigation bars.
class ReserveBottomBar extends StatelessWidget {
  // ========================================================================
  // PROPERTIES
  // ========================================================================

  /// Callback function when the reserve button is tapped
  final VoidCallback onTap;

  // ========================================================================
  // CONSTANTS
  // ========================================================================

  /// Color for the reserve button
  static const Color buttonColor = AppColors.primaryBrown;

  /// Color for the promotional banner
  static const Color bannerColor = AppColors.darkGreen;

  /// Width of the reserve button
  static const double buttonWidth = 120.0;

  /// Height of the reserve button
  static const double buttonHeight = 40.0;

  /// Border radius for the reserve button
  static const double buttonBorderRadius = 4.0;

  const ReserveBottomBar({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false, // Only handle bottom safe area
      child: Column(
        mainAxisSize:
            MainAxisSize.min, // Critical: Column must size to children
        children: [
          // Promotional banner section
          _buildPromotionalBanner(),

          // Main reservation bar section
          _buildReservationBar(),
        ],
      ),
    );
  }

  /// Builds the green promotional banner at the top.
  Widget _buildPromotionalBanner() {
    return Container(
      color: bannerColor,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/offer.png"),
          const SizedBox(width: 8),
          Text(
            "Book now & Unlock exclusive rewards!",
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the main reservation bar with pricing and reserve button.
  Widget _buildReservationBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: _buildReservationBarDecoration(),
      child: Row(
        children: [
          // Left side: Pricing and booking details
          Expanded(child: _buildPricingSection()),

          // Right side: Reserve button
          _buildReserveButton(),
        ],
      ),
    );
  }

  /// Builds the decoration for the reservation bar with shadow.
  BoxDecoration _buildReservationBarDecoration() {
    return BoxDecoration(
      color: AppColors.white,
      boxShadow: [
        BoxShadow(
          color: AppColors.shadowColorDark,
          blurRadius: 5,
          offset: const Offset(0, -2), // Shadow at the top
        ),
      ],
    );
  }

  /// Builds the pricing and booking details section.
  Widget _buildPricingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Price row with original, discounted, and duration
        _buildPriceRow(),

        const SizedBox(height: 4),

        // Booking details row with dates and guest count
        _buildBookingDetailsRow(),
      ],
    );
  }

  /// Builds the price row showing original price, discounted price, and duration.
  Widget _buildPriceRow() {
    return const Row(
      children: [
        // Original price (strikethrough)
        Text(
          "₹19,500", // TODO: Replace with actual original price
          style: TextStyle(
            color: AppColors.lightRed,
            decoration: TextDecoration.lineThrough,
            decorationColor: AppColors.lightRed,
          ),
        ),
        SizedBox(width: 8),

        // Discounted price
        Text(
          "₹16,000", // TODO: Replace with actual discounted price
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: AppColors.darkGrey,
          ),
        ),
        SizedBox(width: 8),

        // Duration
        Text(
          "for 2 nights", // TODO: Replace with actual duration
          style: TextStyle(color: AppColors.mediumGrey, fontSize: 12),
        ),
      ],
    );
  }

  /// Builds the booking details row with dates, guest count, and edit icon.
  Widget _buildBookingDetailsRow() {
    return Row(
      children: [
        // Booking details text
        Text(
          "24 Apr - 26 Apr | 8 guests", // TODO: Replace with actual booking details
          style: TextStyle(
            decoration: TextDecoration.underline,
            color: AppColors.darkerGrey,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        ),
        const SizedBox(width: 8),

        // Edit icon
        Image.asset("assets/edit_square.png"),
      ],
    );
  }

  /// Builds the reserve button on the right side.
  Widget _buildReserveButton() {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: buttonWidth,
        height: buttonHeight,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.all(Radius.circular(buttonBorderRadius)),
        ),
        child: Center(
          child: Text(
            "Reserve",
            style: TextStyle(
              color: AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
