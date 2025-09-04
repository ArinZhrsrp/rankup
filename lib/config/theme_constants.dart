import 'package:flutter/material.dart';

// Core System Colors
const Color systemBlue = Color(0xFF00C2FF); // Bright neon blue (System glow)
const Color questGreen = Color(0xFF00FF95); // Accept quest / success
const Color penaltyRed = Color(0xFFFF3B3B); // Warning / penalty
const Color lootGold = Color(0xFFFFD700); // Rewards / loot drops
const Color systemWhite = Color(0xFFE0E0E0); // Text / secondary glow

// Backgrounds
const Color abyssBlue = Color(0xFF0A0E2A); // Deep void blue
const Color voidBlue = Color(0xFF102B72); // Dark system blue
const Color shadowBlack = Color(0xFF0B0B0B); // Shadow overlay
const Color slateGray = Color(0xFF2D2D2D); // Neutral gray (cards, borders)

// Gradients
const LinearGradient splashGradient = LinearGradient(
  colors: [
    abyssBlue,
    voidBlue,
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const RadialGradient systemRadial = RadialGradient(
  radius: 0.9,
  colors: [
    systemBlue,
    questGreen,
    abyssBlue,
  ],
  stops: [0.25, 0.55, 1.0],
);
