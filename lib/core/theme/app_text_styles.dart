import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle emptyState = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Colors.black54,
  );

  static const TextStyle appBartitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: Colors.black87,
  );

  static const TextStyle title = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 12,
    color: Colors.black54,
  );

  static const TextStyle avtar = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.w600,
  );

  static TextStyle email = TextStyle(
    fontSize: 12,
    color: Colors.grey.shade600,
  );

  static TextStyle body = TextStyle(
    fontSize: 14,
    height: 1.4,
    color: Colors.grey.shade800,
  );
}
