import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Responsive {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;
  static const double smallPhoneBreakpoint = 360;

  static bool isMobile(BuildContext context) {
    final data = ResponsiveBreakpoints.of(context);
    if (data.breakpoints.isNotEmpty) {
      return data.smallerThan(TABLET);
    }
    return ScreenUtil().screenWidth < mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    final data = ResponsiveBreakpoints.of(context);
    if (data.breakpoints.isNotEmpty) {
      if (data.equals(TABLET)) {
        return true;
      }
      return data.largerThan(MOBILE) && data.smallerThan(DESKTOP);
    }
    final width = ScreenUtil().screenWidth;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    final data = ResponsiveBreakpoints.of(context);
    if (data.breakpoints.isNotEmpty) {
      return data.equals(DESKTOP) || data.largerThan(DESKTOP);
    }
    return ScreenUtil().screenWidth >= tabletBreakpoint;
  }

  static bool isSmallPhone(BuildContext context) {
    return ScreenUtil().screenWidth < smallPhoneBreakpoint;
  }

  static bool isLargePhone(BuildContext context) {
    final width = ScreenUtil().screenWidth;
    return width >= smallPhoneBreakpoint && width < mobileBreakpoint;
  }

  static double getWidth(BuildContext context) {
    return ScreenUtil().screenWidth;
  }

  static double getHeight(BuildContext context) {
    return ScreenUtil().screenHeight;
  }

  static int getGridColumns(BuildContext context) {
    if (isMobile(context)) {
      if (isSmallPhone(context)) {
        return 1;
      }
      return 2;
    } else if (isTablet(context)) {
      return 3;
    } else {
      return 4;
    }
  }

  static double getPadding(BuildContext context) {
    if (isSmallPhone(context)) {
      return 8.w;
    } else if (isMobile(context)) {
      return 12.w;
    } else if (isTablet(context)) {
      return 16.w;
    } else {
      return 20.w;
    }
  }

  static double getFontSize(BuildContext context, double baseSize) {
    double size = baseSize;
    if (isSmallPhone(context)) {
      size = baseSize * 0.85;
    } else if (isMobile(context)) {
      size = baseSize;
    } else if (isTablet(context)) {
      size = baseSize * 1.1;
    } else {
      size = baseSize * 1.2;
    }

    return size.sp;
  }

  static double getItemAspectRatio(BuildContext context) {
    if (isSmallPhone(context)) {
      return 1 / 1.4;
    } else if (isMobile(context)) {
      return 1 / 1.3;
    } else if (isTablet(context)) {
      return 1 / 1.25;
    } else {
      return 1 / 1.2;
    }
  }

  static double scaleWidth(double value) => value.w;

  static double scaleHeight(double value) => value.h;

  static double scaleRadius(double value) => value.r;

  static EdgeInsets scaledPaddingAll(double value) =>
      EdgeInsets.all(scaleWidth(value));

  static EdgeInsets scaledSymmetric(
          {double horizontal = 0, double vertical = 0}) =>
      EdgeInsets.symmetric(
        horizontal: scaleWidth(horizontal),
        vertical: scaleHeight(vertical),
      );
}
