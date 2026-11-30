import 'package:kora_clash/player_card.dart';
import 'package:material_ui/material_ui.dart';

// 🖼️ The photo box: one place, reused by CardTile and CardPage
Widget photoBox(Player card, double size) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
    child: Center(
      // 🖼️ player photo goes here later
      child: Text(card.emoji, style: TextStyle(fontSize: size * 0.6)),
    ),
  );
}

// 💊 A white pill with bold text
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

// 🃏 One card on the pitch
class CardTile extends StatelessWidget {
  const CardTile({super.key, required this.card, required this.picked});

  final Player card;
  final bool picked;

  BoxDecoration _frame() {
    return BoxDecoration(
      color: card.color(),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: picked ? Colors.white : card.color(), width: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: _frame(),
      child: Column(
        children: [
          photoBox(card, 90),
          const SizedBox(height: 4),
          Text(
            card.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          Text(
            card.position(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: Colors.white),
          ),
          const SizedBox(height: 4),
          pill('💪 ${card.power()}'),
          Text('💰 ${card.price}', style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
