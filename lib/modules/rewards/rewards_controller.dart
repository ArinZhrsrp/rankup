import 'package:get/get.dart';

class Reward {
  final String name;
  final String description;
  final int amount;
  final bool claimed;

  Reward({
    required this.name,
    required this.description,
    required this.amount,
    this.claimed = false,
  });

  Reward copyWith({
    String? name,
    String? description,
    int? amount,
    bool? claimed,
  }) {
    return Reward(
      name: name ?? this.name,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      claimed: claimed ?? this.claimed,
    );
  }
}

class RewardsController extends GetxController {
  // List of rewards
  final rewards = <Reward>[
    Reward(
      name: "Elixir of Strength",
      description: "Permanently increases STR by +5.",
      amount: 1,
    ),
    Reward(
      name: "Gold",
      description: "Shiny coins to trade for items.",
      amount: 500,
    ),
    Reward(
      name: "Skill Book: Shadow Step",
      description: "Unlocks the Shadow Step ability.",
      amount: 1,
    ),
  ];

  // Claim reward by index
  void claimReward(int index) {
    final reward = rewards[index];
    if (!reward.claimed) {
      rewards[index] = reward.copyWith(claimed: true);
      update(); // refresh UI
    }
  }
}
