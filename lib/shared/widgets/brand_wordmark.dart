import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

/// Brand logo for Vignex Apps, shared by the header, mobile menu and footer.
class BrandWordmark extends StatelessWidget {
  final double height;

  /// Adds a white backing so the dark lettering stays readable on dark surfaces.
  final bool onDark;

  const BrandWordmark({
    super.key,
    this.height = 40,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      'assets/logo.png',
      height: height,
      fit: BoxFit.contain,
      semanticLabel: AppConstants.appName,
    );

    if (!onDark) return logo;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: logo,
    );
  }
}
