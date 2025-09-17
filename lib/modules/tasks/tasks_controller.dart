import 'package:get/get.dart';

class Quest {
  String title;
  int xp;
  bool completed;

  Quest({required this.title, required this.xp, this.completed = false});
}

class TasksController extends GetxController {
  // Quests list (plain list, no .obs)
  final quests = <Quest>[
    Quest(title: "Do 100 Pushups", xp: 50, completed: false),
    Quest(title: "Run 2 KM", xp: 80, completed: true),
    Quest(title: "Read 20 Pages", xp: 30, completed: true),
  ];

  // Progress
  int get totalQuests => quests.length;
  int get completedQuests => quests.where((q) => q.completed).length;
  double get progress => totalQuests == 0 ? 0 : completedQuests / totalQuests;

  // Toggle completion
  void toggleQuest(int index) {
    quests[index].completed = !quests[index].completed;
    update(); // <- notify GetBuilder
  }

  // Claim rewards (stub for now)
  void claimRewards() {
    if (completedQuests == totalQuests) {
      // Logic: grant rewards, reset quests, etc.
      print("Rewards claimed!");
    }
  }
}
