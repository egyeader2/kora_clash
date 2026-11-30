import 'package:material_ui/material_ui.dart';

// ⚽ Every card in the game is a PlayerCard
class Player {
  String name;
  String emoji;
  int attack;
  int defense;
  int price;

  Player(this.name, this.emoji, this.attack, this.defense, this.price);

  String position() => '⚽ Player';

  Color color() => Colors.grey.shade700;

  int power() => attack + defense;

  String specialMove() => '🏃 Runs fast';
}

// ⚡ A Striker IS A PlayerCard, with its own power
class Striker extends Player {

  Striker(super.name, super.emoji, super.attack, super.defense, super.price);

  @override
  String position() => '⚡ Striker';

  @override
  Color color() => Colors.red.shade700;

  @override
  int power() => attack * 2 + defense;

  @override
  String specialMove() => '🚀 Rocket shot';
}

// 🛡️ A Defender IS A PlayerCard too
class Defender extends Player {
  Defender(super.name, super.emoji, super.attack, super.defense, super.price);

  @override
  String position() => '🛡️ Defender';

  @override
  Color color() => Colors.blue.shade700;

  @override
  int power() => attack + defense * 2;

  @override
  String specialMove() => '${super.specialMove()} + 🦵 slide tackle';
}

// 🧤 A Keeper IS A PlayerCard too
class Keeper extends Player {
  Keeper(super.name, super.emoji, super.attack, super.defense, super.price);

  @override
  String position() => '🧤 Keeper';

  @override
  Color color() => Colors.orange.shade800;

  @override
  int power() => defense * 2;

  @override
  String specialMove() => '🕷️ Flying save';
}
