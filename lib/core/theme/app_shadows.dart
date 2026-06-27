import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  /// Small Shadow
  static List<BoxShadow> small = [
    BoxShadow(
      color: Colors.black.withOpacity(.08),
      blurRadius: 8,
      spreadRadius: 1,
      offset: const Offset(0, 3),
    ),
  ];

  /// Medium Shadow
  static List<BoxShadow> medium = [
    BoxShadow(
      color: Colors.black.withOpacity(.12),
      blurRadius: 18,
      spreadRadius: 2,
      offset: const Offset(0, 8),
    ),
  ];

  /// Large Shadow
  static List<BoxShadow> large = [
    BoxShadow(
      color: Colors.black.withOpacity(.20),
      blurRadius: 35,
      spreadRadius: 3,
      offset: const Offset(0, 16),
    ),
  ];

  /// Glow Shadow
  static List<BoxShadow> glow = [
    BoxShadow(
      color: const Color(0xff5B4BFF).withOpacity(.35),
      blurRadius: 45,
      spreadRadius: 2,
      offset: const Offset(0, 0),
    ),
  ];

  /// Pink Glow
  static List<BoxShadow> pinkGlow = [
    BoxShadow(
      color: const Color(0xffFF6B8A).withOpacity(.30),
      blurRadius: 35,
      spreadRadius: 1,
      offset: const Offset(0, 0),
    ),
  ];

  /// Cyan Glow
  static List<BoxShadow> cyanGlow = [
    BoxShadow(
      color: const Color(0xff22D3EE).withOpacity(.25),
      blurRadius: 35,
      spreadRadius: 1,
      offset: const Offset(0, 0),
    ),
  ];
}