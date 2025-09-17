import 'package:flutter/material.dart';

// Core System Colors
const Color systemBlue = Color(0xFF00C2FF); // Bright neon blue (System glow)
const Color questGreen = Color(0xFF00FF95); // Accept quest / success
const Color penaltyRed = Color(0xFFFF3B3B); // Warning / penalty
const Color lootGold = Color(0xFFFFD700); // Rewards / loot drops
const Color systemWhite = Color(0xFFE0E0E0); // Main text / secondary glow

// Backgrounds
const Color abyssBlue = Color(0xFF0A0E2A); // Deep void blue
const Color voidBlue = Color(0xFF102B72); // Dark system blue
const Color shadowBlack = Color(0xFF0B0B0B); // Shadow overlay
const Color slateGray = Color(0xFF2D2D2D); // Neutral gray (cards, borders)

// Semi-transparent variants
const Color systemWhite70 = Color(0xB3E0E0E0); // ~70% opacity white
const Color systemBlue20 = Color(0x3300C2FF); // ~20% opacity blue
const Color systemBlueLight = Color(0xFF66D9FF); // Lighter neon blue

// Greyscale Palette
const Color systemGrayLight = Color(0xFFD6D6D6); // Light gray (borders)
const Color systemGray =
    Color(0xFF9E9E9E); // Medium gray (icons, text inactive)
const Color systemGrayDark = Color(0xFF616161); // Dark gray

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
