import 'dart:math';

import 'package:kora_clash/data/enums.dart';
import 'package:kora_clash/models/flag.dart';


abstract class Player {
  final String name;
  final Flag flag;
  final int attack;
  final int defense;
  final int price;

  final PlayerType type;

  Player({required this.name, required this.flag, required this.attack, required this.defense, required this.price, required this.type});

  int power();

  String specialMove() => '🏃 Runs fast';

  // a stat plus luck (0 to 29)
  int roll(int stat) => stat + Random().nextInt(30);
}

class Striker extends Player {
  Striker({required super.name, required super.flag, required super.attack, required super.defense, required super.price}) : super(type: PlayerType.striker);

  @override
  int power() => attack * 2 + defense;

  @override
  String specialMove() => '🚀 Rocket shot';

  // dribble past a defender: my attack vs their tackle
  DuelResult dribble(Defender defender) {
    if (roll(attack) > defender.tackle()) {
      return DuelResult.passed;
    }
    return DuelResult.tackled;
  }

  // shoot at the keeper: my attack vs their save
  ShotResult shoot(Keeper keeper) {
    if (roll(attack) > keeper.save()) {
      return ShotResult.goal;
    }
    return ShotResult.saved;
  }

  // penalty: a +10 bonus for the striker
  ShotResult penalty(Keeper keeper) {
    if (roll(attack + 10) > keeper.save()) {
      return ShotResult.goal;
    }
    return ShotResult.saved;
  }
}

// A Defender: stops the dribble
class Defender extends Player {
  Defender({required super.name, required super.flag, required super.attack, required super.defense, required super.price}) : super(type: PlayerType.defender);

  @override
  int power() => attack + (defense * 2);

  @override
  String specialMove() => '🦵 Slide tackle';

  // tackle the striker: my defense plus luck
  int tackle() => roll(defense);
}

// A Keeper: saves the shot
class Keeper extends Player {
  Keeper({required super.name, required super.flag, required super.attack, required super.defense, required super.price}) : super(type: PlayerType.keeper);

  @override
  int power() => defense * 2;

  @override
  String specialMove() => '🧤 Flying save';

  // save the shot: my defense plus luck
  int save() => roll(defense);
}
