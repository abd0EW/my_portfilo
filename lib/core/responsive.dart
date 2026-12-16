import 'package:flutter/widgets.dart';

class Breakpoints {
  Breakpoints._();

  static const double mobile = 700;
  static const double tablet = 1050;
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isMobile => screenWidth < Breakpoints.mobile;

  bool get isTablet =>
      screenWidth >= Breakpoints.mobile && screenWidth < Breakpoints.tablet;

  bool get isDesktop => screenWidth >= Breakpoints.tablet;

  /// الهامش الأفقي للمحتوى.
  double get hPad => isMobile ? 20 : 40;
}
