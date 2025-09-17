import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankup/components/custom_scaffold.dart';
import 'package:rankup/config/theme_constants.dart';
import 'package:rankup/modules/tasks/tasks_controller.dart';

class TasksView extends GetView<TasksController> {
  const TasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TasksController>(
      builder: (controller) {
        return CustomScaffold(
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress Tracker
                Text(
                  "Progress: ${controller.completedQuests} / ${controller.totalQuests}",
                  style: const TextStyle(
                    color: systemWhite70,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),

                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: controller.progress,
                    minHeight: 8,
                    backgroundColor: systemGrayDark.withOpacity(0.4),
                    valueColor: const AlwaysStoppedAnimation(questGreen),
                  ),
                ),

                const SizedBox(height: 24),

                // Quest List
                Expanded(
                  child: ListView.separated(
                    itemCount: controller.quests.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final quest = controller.quests[index];
                      return _buildQuestItem(
                        quest,
                        () => controller.toggleQuest(index),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // Penalty Section
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: penaltyRed.withOpacity(0.15),
                    border: Border.all(color: penaltyRed, width: 1.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: penaltyRed),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Failure to complete quests will result in penalties!",
                          style: TextStyle(
                            color: penaltyRed,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Claim Rewards Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: questGreen,
                      foregroundColor: shadowBlack,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed:
                        controller.completedQuests == controller.totalQuests
                            ? controller.claimRewards
                            : null,
                    child: const Text(
                      "CLAIM REWARDS",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuestItem(Quest quest, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: shadowBlack.withOpacity(0.6),
          border: Border.all(
            color: quest.completed ? questGreen : systemBlue20,
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              quest.completed
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked,
              color: quest.completed ? questGreen : systemGray,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                quest.title,
                style: TextStyle(
                  color: quest.completed ? systemGray : systemWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              "+${quest.xp} XP",
              style: const TextStyle(
                color: questGreen,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
