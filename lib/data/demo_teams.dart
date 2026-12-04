import 'package:kora_clash/data/cards_data.dart';
import 'package:kora_clash/models/player.dart';
import 'package:kora_clash/models/team.dart';

List<Striker> _strikers = allCards.whereType<Striker>().toList();
List<Defender> _defenders = allCards.whereType<Defender>().toList();
List<Keeper> _keepers = allCards.whereType<Keeper>().toList();

// first of each type
Team myTeam() => Team(name: 'Me', striker: _strikers[0], defender: _defenders[0], keeper: _keepers[0]);

// second of each type
Team cpuTeam() => Team(name: 'CPU', striker: _strikers[1], defender: _defenders[1], keeper: _keepers[1]);
