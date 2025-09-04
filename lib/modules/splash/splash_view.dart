import 'package:flutter/material.dart';
import 'dart:async';

import 'package:rankup/components/flicker_widget.dart';
import 'package:rankup/config/assets_path/image_asset_path.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  bool showWelcome = false;
  bool showInit = false;
  bool showProgress = false;
  bool showVersion = false;

  @override
  void initState() {
    super.initState();

    // Step 1: Show welcome after 1s
    Timer(const Duration(seconds: 1), () {
      setState(() {
        showWelcome = true;
      });
    });
  }

  void _onFlickerDone() {
    // Step 2: Fade in initializing text
    Timer(const Duration(milliseconds: 200), () {
      setState(() => showInit = true);
    });

    // Step 3: Fade in progress bar
    Timer(const Duration(milliseconds: 600), () {
      setState(() => showProgress = true);
    });

    // Step 4: Fade in version + tagline
    Timer(const Duration(milliseconds: 1200), () {
      setState(() => showVersion = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0A0E2A), // abyssBlue
              Color(0xFF102B72), // voidBlue
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              ImageAssetPath.appIconNoBg,
              height: 200,
            ),

            // Welcome flicker -> static
            if (showWelcome)
              FlickerWidget(
                flickerDuration: const Duration(milliseconds: 1500),
                onFinish: _onFlickerDone,
                child: const Text(
                  "WELCOME",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00C2FF),
                    letterSpacing: 4,
                    shadows: [
                      Shadow(color: Color(0xFF00C2FF), blurRadius: 18),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 30),

            // Initializing system
            AnimatedOpacity(
              opacity: showInit ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              child: const Text(
                "INITIALIZING SYSTEM...",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Progress Bar
            AnimatedOpacity(
              opacity: showProgress ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              child: SizedBox(
                width: 240,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: showProgress ? 1.0 : 0.0),
                  duration: const Duration(seconds: 3),
                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      value: value,
                      minHeight: 6,
                      backgroundColor:
                          const Color(0xFF00C2FF).withValues(alpha: 0.2),
                      valueColor:
                          const AlwaysStoppedAnimation(Color(0xFF00C2FF)),
                      borderRadius: BorderRadius.circular(8),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Version + tagline
            AnimatedOpacity(
              opacity: showVersion ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              child: const Column(
                children: [
                  Text(
                    "FITNESS QUEST v1.0",
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "BECOME THE STRONGEST",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00FF95),
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
