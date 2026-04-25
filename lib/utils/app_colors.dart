import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFF0D1117);
  static const surface = Color(0xFF161B22);
  static const card = Color(0xFF21262D);
  static const accent = Color(0xFF00D9A6);
  static const accentSoft = Color(0xFF003D2E);
  static const textPrimary = Color(0xFFE6EDF3);
  static const textSecondary = Color(0xFF8B949E);
  static const border = Color(0xFF30363D);
  static const danger = Color(0xFFFF6B6B);
  static const warning = Color(0xFFFFB347);
}

class CalendarEvent {
  final String title;
  final String time;
  final Color color;
  final DateTime date;

  const CalendarEvent({
    required this.title,
    required this.time,
    required this.date,
    this.color = AppColors.accent,
  });
}