import 'package:flutter/material.dart';
import 'package:scapez_assignment/core/theme/app_colors.dart';
import 'package:scapez_assignment/features/coupon/presentation/widgets/bottom_bar.dart';
import 'package:scapez_assignment/features/coupon/presentation/widgets/coupon_card.dart';
import 'package:scapez_assignment/features/coupon/presentation/widgets/custom_appbar.dart';

// ============================================================================
// DATA MODELS
// ============================================================================

/// Dummy data model for coupon information.
///
/// TODO: Replace with actual data model from domain layer or API response.
/// This should include properties like title, code, discount, expiry date, etc.
class CouponData {
  final String id;

  CouponData(this.id);

  // TODO: Add other properties like:
  // - String title
  // - String code
  // - double discount
  // - DateTime expiryDate
  // - String description
}

// ============================================================================
// COUPON SCREEN
// ============================================================================

/// Main screen displaying available coupons and payment offers.
///
/// This screen shows:
/// - Main promotional coupons at the top
/// - Payment offers section
/// - Additional coupons below
/// - Bottom navigation bar with reservation details
class CouponScreen extends StatelessWidget {
  const CouponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ========================================================================
    // DATA PREPARATION
    // ========================================================================
    // TODO: Replace with actual data from ViewModel or API
    // This data should come from a state management solution (Bloc, Provider, etc.)
    final List<CouponData> mainCoupons = [CouponData('1'), CouponData('2')];
    final List<CouponData> otherCoupons = [CouponData('3'), CouponData('4')];

    // ========================================================================
    // WIDGET BUILDING
    // ========================================================================
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(context),
      body: _buildBody(mainCoupons, otherCoupons),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  /// Builds the custom app bar with logo, menu, and back button.
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      showBackButton: true,
      title: 'Coupons',
      onLogoTap: () {
        // TODO: Navigate to home screen
        print('Logo tapped');
      },
      onMenuTap: () {
        // TODO: Open side menu or navigation drawer
        print('Menu tapped');
      },
      onBackTap: () {
        // Navigate back to previous screen
        print('Back tapped');
        Navigator.of(context).pop();
      },
    );
  }

  /// Builds the main body content with coupon cards.
  Widget _buildBody(
    List<CouponData> mainCoupons,
    List<CouponData> otherCoupons,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      children: _buildCouponList(mainCoupons, otherCoupons),
    );
  }

  /// Builds the bottom navigation bar with reservation details.
  Widget _buildBottomBar(BuildContext context) {
    return ReserveBottomBar(
      onTap: () {
        // Show success snackbar in the middle of the screen
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Successfully applied',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            backgroundColor: AppColors.darkGreen,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 3),
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height * 0.3,
              left: 20,
              right: 20,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      },
    );
  }

  /// Dynamically builds the list of coupon widgets.
  ///
  /// This method creates a scrollable list containing:
  /// 1. Main promotional coupons
  /// 2. "Payment offers:" section title
  /// 3. Additional payment offer coupons
  List<Widget> _buildCouponList(
    List<CouponData> mainCoupons,
    List<CouponData> otherCoupons,
  ) {
    final List<Widget> items = [];

    // Add main promotional coupons
    for (var _ in mainCoupons) {
      items.add(const CouponCardLayout());
      items.add(const SizedBox(height: 16));
    }

    // Add section title for payment offers
    items.add(const SizedBox(height: 8));
    items.add(
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Text(
          "Payment offers:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.darkGrey,
          ),
        ),
      ),
    );
    items.add(const SizedBox(height: 16));

    // Add payment offer coupons
    for (var _ in otherCoupons) {
      items.add(const CouponCardLayout());
      items.add(const SizedBox(height: 16));
    }

    return items;
  }
}
