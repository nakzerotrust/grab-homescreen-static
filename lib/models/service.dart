import 'package:flutter/widgets.dart';

class Service {
  final String title;
  final String assetPath;

  /// Shown when the PNG asset is missing, so the grid never looks broken.
  final IconData? fallbackIcon;

  const Service({
    required this.title,
    required this.assetPath,
    this.fallbackIcon,
  });
}
