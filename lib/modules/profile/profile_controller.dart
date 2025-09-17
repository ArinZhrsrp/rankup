import 'package:get/get.dart';

class ProfileController extends GetxController {
  String username = "Shadow Monarch";
  int level = 12;
  int currentExp = 850;
  int maxExp = 1200;

  // Base stats
  int strength = 65;
  int agility = 72;
  int vitality = 60;
  int intelligence = 58;
  int sense = 40;

  double get expProgressFraction => currentExp / maxExp;
}
