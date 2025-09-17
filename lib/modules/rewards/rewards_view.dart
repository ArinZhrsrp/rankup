import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankup/components/custom_scaffold.dart';
import 'package:rankup/config/theme_constants.dart';
import 'package:rankup/modules/rewards/rewards_controller.dart';

class RewardsView extends GetView<RewardsController> {
  const RewardsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RewardsController>(
      builder: (controller) {
        return CustomScaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Available Rewards",
                  style: TextStyle(
                    color: systemWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.separated(
                    itemCount: controller.rewards.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final reward = controller.rewards[index];
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: shadowBlack.withOpacity(0.6),
                          border: Border.all(
                            color: reward.claimed ? systemGray : systemBlue20,
                            width: 1.2,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              reward.claimed
                                  ? Icons.check_circle
                                  : Icons.card_giftcard,
                              color:
                                  reward.claimed ? systemGray : systemBlueLight,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    reward.name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: reward.claimed
                                          ? systemGray
                                          : systemWhite,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    reward.description,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: systemWhite70,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "x${reward.amount}",
                              style: const TextStyle(
                                color: questGreen,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: reward.claimed
                                  ? null
                                  : () => controller.claimReward(index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    reward.claimed ? systemGray : questGreen,
                                foregroundColor: shadowBlack,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                reward.claimed ? "CLAIMED" : "CLAIM",
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
