import 'package:flutter/material.dart';

import '../Responsive/responsive_mobile_type.dart';

class Responsive {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width < mobileBreakpoint) {
      return DeviceType.mobile;
    }

    if (width < tabletBreakpoint) {
      return DeviceType.tablet;
    }

    return DeviceType.desktop;
  }

  static bool isMobile(BuildContext context) {
    return getDeviceType(context) == DeviceType.mobile;
  }

  static bool isTablet(BuildContext context) {
    return getDeviceType(context) == DeviceType.tablet;
  }

  static bool isDesktop(BuildContext context) {
    return getDeviceType(context) == DeviceType.desktop;
  }

  // Responsive value
  static double value({
    required BuildContext context,
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    final deviceType = getDeviceType(context);

    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;

      case DeviceType.tablet:
        return tablet ?? mobile;

      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
    }
  }

  static double width(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static double height(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }

  static double horizontalPadding(BuildContext context) {
    return value(
      context: context,
      mobile: 16,
      tablet: 32,
      desktop: 60,
    );
  }

  static double maxContentWidth(BuildContext context) {
    if (isDesktop(context)) {
      return 1200;
    }

    if (isTablet(context)) {
      return 900;
    }

    return width(context);
  }
}