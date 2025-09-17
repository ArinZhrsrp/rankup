import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankup/config/theme_constants.dart';
import 'package:rankup/modules/profile/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (controller) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            gradient: splashGradient,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Text(
                "STATUS WINDOW",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: systemBlue,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 20),

              // Player Name + Level
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    controller.username,
                    style: const TextStyle(
                      color: systemWhite,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Level ${controller.level}",
                    style: const TextStyle(
                      color: systemWhite70,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // EXP bar
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("EXP", style: TextStyle(color: systemWhite70)),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: controller.expProgressFraction,
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(8),
                    backgroundColor: systemGray.withOpacity(0.3),
                    color: systemBlue,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "${controller.currentExp} / ${controller.maxExp}",
                    style: const TextStyle(color: systemWhite70, fontSize: 12),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Stats section
              const Text(
                "ATTRIBUTES",
                style: TextStyle(
                  color: systemBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 16),

              _buildStatRow("Strength", controller.strength),
              _buildStatRow("Agility", controller.agility),
              _buildStatRow("Vitality", controller.vitality),
              _buildStatRow("Intelligence", controller.intelligence),
              _buildStatRow("Sense", controller.sense),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: systemWhite)),
          Text(
            value.toString(),
            style: const TextStyle(
              color: systemWhite70,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
