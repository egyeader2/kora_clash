import 'package:kora_clash/models/player.dart';

class Team {
  final String name;
  final Striker striker;
  final Defender defender;
  final Keeper keeper;
  Team({required this.name, required this.striker, required this.defender, required this.keeper});
}
