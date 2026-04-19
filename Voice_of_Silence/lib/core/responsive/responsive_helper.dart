// lib/core/utils/responsive_helper.dart

import 'package:flutter/material.dart';

/// Responsive Helper Class
/// Provides utilities for responsive design across different screen sizes
class ResponsiveHelper {
  final BuildContext context;

  ResponsiveHelper(this.context);

  // Get screen size
  Size get screenSize => MediaQuery.of(context).size;
  double get width => screenSize.width;
  double get height => screenSize.height;

  // Device type checks
  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;

  // Responsive scale factor (بدون تغيير القيم الأصلية)
  double get scaleFactor {
    if (isDesktop) return 1.2;
    if (isTablet) return 1.1;
    return 1.0; // Mobile baseline
  }

  // Max content width (for centering on large screens)
  double get maxContentWidth {
    if (isDesktop) return 500;
    if (isTablet) return 600;
    return width;
  }

  // Get responsive value based on screen size
  T getResponsiveValue<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop && desktop != null) return desktop;
    if (isTablet && tablet != null) return tablet;
    return mobile;
  }

  // Scale any value proportionally
  double scale(double value) => value * scaleFactor;

  // Scale padding
  EdgeInsets scalePadding(EdgeInsets padding) {
    return EdgeInsets.only(
      left: padding.left * scaleFactor,
      right: padding.right * scaleFactor,
      top: padding.top * scaleFactor,
      bottom: padding.bottom * scaleFactor,
    );
  }

  // Scale font size
  double scaleFontSize(double fontSize) => fontSize * scaleFactor;

  // Scale icon size
  double scaleIconSize(double iconSize) => iconSize * scaleFactor;
}

/// Extension for easy access to ResponsiveHelper
extension ResponsiveContext on BuildContext {
  ResponsiveHelper get responsive => ResponsiveHelper(this);
}

/// Responsive Widget Wrapper
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, ResponsiveHelper responsive) builder;

  const ResponsiveBuilder({
    Key? key,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return builder(context, ResponsiveHelper(context));
  }
}

/// Responsive Container with max width
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;

  const ResponsiveContainer({
    Key? key,
    required this.child,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: responsive.maxContentWidth),
        padding: padding,
        child: child,
      ),
    );
  }
}