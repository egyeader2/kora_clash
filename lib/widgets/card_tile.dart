import 'package:kora_clash/data/enums.dart';
import 'package:kora_clash/models/player.dart';
import 'package:material_ui/material_ui.dart';

// The photo box: one place, reused by CardTile and CardPage
Widget photoBox(Player player, double size) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
    child: Center(
      // player photo goes here later
      child: Text(player.flag.emoji, style: TextStyle(fontSize: size * 0.6)),
    ),
  );
}

// A white pill with bold text
Widget pill(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
    ),
  );
}

Color cardColor(PlayerType type) {
  switch (type) {
    case PlayerType.defender:
      return Colors.red;
    case PlayerType.striker:
      return Colors.lightGreen;
    case PlayerType.keeper:
      return Colors.lightBlue;
  }
}

// One card on the pitch
class CardTile extends StatelessWidget {
  const CardTile({super.key, required this.player, required this.picked});

  final Player player;
  final bool picked;

  BoxDecoration _frame() {
    return BoxDecoration(
      color: cardColor(player.type),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: picked ? const Color.fromARGB(255, 106, 85, 85) : cardColor(player.type), width: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: _frame(),
      child: Column(
        children: [
          photoBox(player, 90),
          const SizedBox(height: 4),
          Text(
            player.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          Text(
            player.type.toString(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: Colors.white),
          ),
          const SizedBox(height: 4),
          pill('💪 ${player.power()}'),
          Text('💰 ${player.price}', style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
