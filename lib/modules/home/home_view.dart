import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankup/components/custom_scaffold.dart';
import 'package:rankup/config/theme_constants.dart';
import 'package:rankup/modules/home/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return CustomScaffold(
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Player Info (Updated UI)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: shadowBlack.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: systemBlue20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Hunter Name
                        const Text(
                          "Hunter: Sung Jin-Woo",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: systemWhite,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Rank + Level Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Rank Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                border:
                                    Border.all(color: questGreen, width: 1.5),
                                color: questGreen.withOpacity(0.15),
                              ),
                              child: const Text(
                                "Rank: E → ?",
                                style: TextStyle(
                                  color: questGreen,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),

                            // Level Highlight
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: const [
                                Text(
                                  "Level",
                                  style: TextStyle(
                                    color: systemGrayLight,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  "12",
                                  style: TextStyle(
                                    color: lootGold,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    shadows: [
                                      Shadow(
                                        color: lootGold,
                                        blurRadius: 12,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 20,
                  ),

                  const SizedBox(height: 20),

                  // 🔹 XP Progress
                  const Text("EXP Progress",
                      style: TextStyle(
                          color: systemWhite70,
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: 0.45,
                      minHeight: 12,
                      backgroundColor: abyssBlue,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(systemBlue),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 🔹 Daily Quest Summary
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [abyssBlue, voidBlue],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: systemGrayLight),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Daily Quest",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: systemWhite)),
                        const SizedBox(height: 12),
                        _buildQuestRow("Do 100 Push-ups", true),
                        _buildQuestRow("Run 5 KM", false),
                        _buildQuestRow("Read 30 mins", false),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 🔹 System Messages
                  const Text("System Log",
                      style: TextStyle(
                          color: systemWhite70,
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  _buildSystemMessage("Daily Quest has been issued."),
                  _buildSystemMessage("Penalty Zone will activate in 2h."),
                  _buildSystemMessage("Reward available: Random Box."),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuestRow(String quest, bool completed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(
            completed ? Icons.check_circle : Icons.circle_outlined,
            color: completed ? questGreen : systemGray,
            size: 20,
          ),
          const SizedBox(width: 10),
          Text(
            quest,
            style: TextStyle(
              color: completed ? systemWhite70 : systemWhite,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemMessage(String message) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: shadowBlack.withOpacity(0.6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: systemBlue20),
      ),
      child: Text(
        message,
        style: const TextStyle(color: systemWhite, fontSize: 14),
      ),
    );
  }
}
