import 'package:flutter/material.dart';

import 'app_breakpoints.dart';

extension ResponsiveContextExtension on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);

  double get screenWidth => screenSize.width;

  double get screenHeight => screenSize.height;

  bool get isMobile => screenWidth < AppBreakpoints.mobile;

  bool get isTablet =>
      screenWidth >= AppBreakpoints.mobile &&
      screenWidth < AppBreakpoints.tablet;

  bool get isDesktop => screenWidth >= AppBreakpoints.tablet;

  double responsiveValue({
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop) return desktop ?? tablet ?? mobile;
    if (isTablet) return tablet ?? mobile;
    return mobile;
  }

  EdgeInsets get pagePadding {
    return EdgeInsets.symmetric(
      horizontal: responsiveValue(mobile: 20, tablet: 40, desktop: 72),
      vertical: responsiveValue(mobile: 20, tablet: 28, desktop: 36),
    );
  }

  double get maxContentWidth {
    return responsiveValue(mobile: double.infinity, tablet: 560, desktop: 640);
  }
}
