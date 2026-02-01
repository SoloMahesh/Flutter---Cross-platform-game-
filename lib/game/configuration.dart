import 'package:flutter/material.dart';

class Config {
  // Game Physics
  static const double gravity = 800.0;
  static const double jumpForce = -300.0;
  static const double birdSpeed = 200.0;
  static const double groundScrollingSpeed = 100.0;

  // Dimensions
  static const double birdRadius = 20.0;
  static const double pipeGap = 180.0;
  static const double pipeWidth = 60.0;

  // Colors (Twilight Palette)
  static const Color skyTop = Color(0xFF0B1026); // Deep midnight blue
  static const Color skyBottom = Color(0xFF2B3266); // Lighter twilight blue
  static const Color starColor = Color(0xFFFFFDEA); // Soft star white
  
  static const Color hillBack = Color(0xFF151D3B); // Distant silhouettes
  static const Color hillFront = Color(0xFF1E2749); // Closer silhouettes
  
  static const Color birdColor = Color(0xFFFFD700); // Gold/Amber
  static const Color birdGlow = Color(0x88FFD700); 

  static const Color obstacleColor = Color(0xFF0F152E); // Dark terrain
}
