import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankup/config/theme_constants.dart';
import 'package:rankup/modules/home/home_view.dart';
import 'package:rankup/modules/mainboard/mainboard_controller.dart';
import 'package:rankup/modules/profile/profile_view.dart';
import 'package:rankup/modules/rewards/rewards_view.dart';
import 'package:rankup/modules/tasks/tasks_view.dart';

class MainBoardView extends GetView<MainBoardController> {
  const MainBoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainBoardController>(
      builder: (controller) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (controller.showQuestPopup && !controller.closePopupForToday) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return QuestPopupDialog(controller: controller);
              },
            );
          }
        });

        return Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(70),
            child: Container(
              decoration: const BoxDecoration(
                gradient: splashGradient,
                border: Border(
                  bottom: BorderSide(color: systemBlue, width: 1.2),
                ),
              ),
              child: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: false,
                title: Text(
                  controller.titles[controller.selectedIndex],
                  style: const TextStyle(
                    color: systemBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    shadows: [
                      Shadow(
                        color: systemBlue20,
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          body: Container(
            decoration: const BoxDecoration(
              gradient: splashGradient, // same gradient as appBar & bottom nav
            ),
            child: IndexedStack(
              index: controller.selectedIndex,
              children: const [
                HomeView(),
                TasksView(),
                RewardsView(),
                ProfileView(), // Placeholder for Profile
              ],
            ),
          ),

          // Sleek Techy Bottom Navigation
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              gradient: splashGradient,
              border: Border(
                top: BorderSide(color: systemBlue, width: 1.2),
              ),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              selectedItemColor: systemBlue,
              unselectedItemColor: systemGray,
              currentIndex: controller.selectedIndex,
              onTap: controller.onNavTapped,
              type: BottomNavigationBarType.fixed,
              items: [
                _buildNavItem(
                  Icons.fitness_center,
                  "Home",
                  0,
                ),
                _buildNavItem(
                  Icons.list_alt_rounded,
                  "Tasks",
                  1,
                ),
                _buildNavItem(
                  Icons.redeem_rounded,
                  "Rewards",
                  2,
                ),
                _buildNavItem(
                  Icons.person_rounded,
                  "Profile",
                  3,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  BottomNavigationBarItem _buildNavItem(
      IconData icon, String label, int index) {
    final bool isSelected = controller.selectedIndex == index;

    return BottomNavigationBarItem(
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? systemBlue : systemGray,
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(top: 4),
            height: 2,
            width: isSelected ? 18 : 0,
            decoration: BoxDecoration(
              color: systemBlue,
              borderRadius: BorderRadius.circular(2),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: systemBlue20,
                        blurRadius: 8,
                        spreadRadius: 1,
                      )
                    ]
                  : [],
            ),
          ),
        ],
      ),
      label: label,
    );
  }
}

class QuestPopupDialog extends StatelessWidget {
  final MainBoardController controller;
  const QuestPopupDialog({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent, // remove default background
        child: Container(
          margin: EdgeInsets.all(20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: splashGradient, // neon gradient
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: systemBlue.withOpacity(0.6),
                blurRadius: 20,
                spreadRadius: 5,
              ),
              BoxShadow(
                color: questGreen.withOpacity(0.3),
                blurRadius: 40,
                spreadRadius: 10,
              ),
            ],
            border: Border.all(color: systemBlue, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.redAccent),
                  const SizedBox(width: 8),
                  const Text(
                    'QUEST INFO',
                    style: TextStyle(
                      color: systemWhite,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: systemBlue20,
                          blurRadius: 8,
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DAILY QUEST - TRAIN TO BECOME A FORMIDABLE COMBATANT',
                      style: TextStyle(
                        color: systemWhite,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            color: systemBlue20,
                            blurRadius: 6,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'GOALS',
                      style: TextStyle(
                        color: questGreen,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            color: questGreen.withOpacity(0.5),
                            blurRadius: 6,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...controller.questGoals.entries.map((e) {
                      return Text(
                        '- ${e.key} [${controller.questProgress[e.key]}/${e.value}]',
                        style: const TextStyle(
                          color: systemWhite70,
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                    const Text(
                      'CAUTION! - IF THE DAILY QUEST REMAINS INCOMPLETE, PENALTIES WILL BE GIVEN ACCORDINGLY.',
                      style: TextStyle(
                        color: penaltyRed,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            color: penaltyRed,
                            blurRadius: 8,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      controller.closePopupOnce();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Close Once'),
                  ),
                  TextButton(
                    onPressed: () {
                      controller.closePopupToday();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Close For Today'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
