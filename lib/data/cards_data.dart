import 'package:kora_clash/data/flags.dart';
import 'package:kora_clash/models/player.dart';

List<Player> allCards = [
  Striker(name: 'Salah', flag: egypt, attack: 89, defense: 45, price: 900),
  Striker(name: 'Haaland', flag: norway, attack: 91, defense: 45, price: 950),
  Striker(name: 'Mbappé', flag: france, attack: 92, defense: 36, price: 950),
  Defender(name: 'Van Dijk', flag: netherlands, attack: 45, defense: 89, price: 800),
  Defender(name: 'Hakimi', flag: morocco, attack: 70, defense: 78, price: 750),
  Defender(name: 'Rúben Dias', flag: portugal, attack: 40, defense: 88, price: 700),
  Keeper(name: 'Courtois', flag: belgium, attack: 15, defense: 90, price: 800),
  Keeper(name: 'Alisson', flag: brazil, attack: 12, defense: 89, price: 750),
  Keeper(name: 'El Shenawy', flag: egypt, attack: 10, defense: 84, price: 600),
];
