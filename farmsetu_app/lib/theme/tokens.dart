import 'package:flutter/material.dart';

class AppColors {
  // Agri palette
  static const seed = Color(0xFF388E3C);
  static const primary = Color(0xFF2E7D32);
  static const primaryLight = Color(0xFF81C784);
  static const surface = Color(0xFFF1F8E9);
  static const textDark = Color(0xFF1B5E20);
  static const accent = Color(0xFF43A047);
  static const warning = Color(0xFFFFB300);
}

class AppRadii {
  static const sm = 10.0;
  static const md = 14.0;
  static const lg = 20.0;
  static const xl = 28.0;
}

class AppSpacing {
  static const xs = 8.0;
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 28.0;
}

class AppShadows {
  static const soft = [
    BoxShadow(
      color: Colors.black12,
      blurRadius: 10,
      offset: Offset(0, 4),
    )
  ];
}
