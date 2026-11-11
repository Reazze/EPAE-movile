import 'package:flutter/material.dart';

abstract final class AppColors {
  // Marca
  static const Color primary = Color(0xFF7A0C1E);
  static const Color primaryDark = Color(0xFF5A0815);
  static const Color primaryLight = Color(0xFFA3162D);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Claro
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFF7F4F4);
  static const Color lightBorder = Color(0xFFE5DEDF);
  static const Color lightTextPrimary = Color(0xFF1F1A1B);
  static const Color lightTextSecondary = Color(0xFF6B6366);

  // Oscuro
  static const Color darkBackground = Color(0xFF140D0F);
  static const Color darkSurface = Color(0xFF211618);
  static const Color darkBorder = Color(0xFF3A2A2D);
  static const Color darkTextPrimary = Color(0xFFF5EFF0);
  static const Color darkTextSecondary = Color(0xFFB8AAAD);
  static const Color darkPrimary = Color(0xFFC2334B);

  // Estados de asistencia
  static const Color onTime = Color(0xFF2E7D32);
  static const Color late = Color(0xFFF9A825);
  static const Color absent = Color(0xFFD32F2F);
  static const Color offline = Color(0xFF546E7A);

  static const Color error = Color(0xFFD32F2F);
  static const Color success = onTime;
  static const Color warning = late;
}