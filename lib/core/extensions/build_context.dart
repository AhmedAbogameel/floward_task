import 'package:flutter/material.dart';

extension BuildContextExtension on BuildContext {
  bool get isMobile {
    return MediaQuery.of(this).size.width < 600;
  }
}
