import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:rankup/components/flicker_widget.dart';
import 'package:rankup/config/assets_path/image_asset_path.dart';
import 'package:rankup/config/theme_constants.dart';
import 'package:rankup/modules/splash/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(builder: (controller) {
      return Scaffold(
        backgroundColor: shadowBlack,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(gradient: splashGradient),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                ImageAssetPath.appIconNoBg,
                height: 200,
              ),

              // WELCOME flicker
              controller.showWelcome
                  ? FlickerWidget(
                      flickerDuration: const Duration(milliseconds: 1500),
                      onFinish: controller.onFlickerDone,
                      child: const Text(
                        "WELCOME",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: systemBlue,
                          letterSpacing: 4,
                          shadows: [
                            Shadow(color: systemBlue, blurRadius: 18),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),

              const SizedBox(height: 30),

              // Initializing system
              AnimatedOpacity(
                opacity: controller.showInit ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 800),
                child: const Text(
                  "INITIALIZING SYSTEM...",
                  style: TextStyle(
                    fontSize: 14,
                    color: systemWhite70,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Progress Bar
              AnimatedOpacity(
                opacity: controller.showProgress ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 800),
                child: SizedBox(
                  width: 240,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(
                      begin: 0.0,
                      end: controller.showProgress ? 1.0 : 0.0,
                    ),
                    duration: const Duration(seconds: 3),
                    builder: (context, value, child) {
                      return LinearProgressIndicator(
                        value: value,
                        minHeight: 6,
                        backgroundColor: systemBlue20,
                        valueColor: const AlwaysStoppedAnimation(systemBlue),
                        borderRadius: BorderRadius.circular(8),
                      );
                    },
                    onEnd: controller.navigateToMainboard,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Version + tagline
              AnimatedOpacity(
                opacity: controller.showVersion ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 800),
                child: const Column(
                  children: [
                    Text(
                      "FITNESS QUEST v1.0",
                      style: TextStyle(fontSize: 12, color: systemWhite70),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "BECOME THE STRONGEST",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: questGreen,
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
    });
  }
}
