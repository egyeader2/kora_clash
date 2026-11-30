import 'package:kora_clash/card_tile.dart';
import 'package:kora_clash/player_card.dart';
import 'package:material_ui/material_ui.dart';

// 🔍 One card, big, with Pick / Not now
class CardPage extends StatelessWidget {
  const CardPage({super.key, required this.card});

  final Player card;

  Widget _name() {
    return Column(
      children: [
        Text(
          card.name,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(card.position(), style: const TextStyle(fontSize: 18, color: Colors.white)),
        Text(card.specialMove(), style: const TextStyle(fontSize: 18, color: Colors.white)),
      ],
    );
  }

  Widget _stats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [pill('⚔️ ${card.attack}'), const SizedBox(width: 8), pill('🛡️ ${card.defense}'), const SizedBox(width: 8), pill('💪 ${card.power()}')],
    );
  }

  Widget _buttons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.white70, foregroundColor: Colors.black87),
          onPressed: () => Navigator.pop(context, false),
          child: const Text('❌ Not now'),
        ),
        const SizedBox(width: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: card.color()),
          onPressed: () => Navigator.pop(context, true),
          child: const Text('✅ Pick'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: card.color(),
      appBar: AppBar(backgroundColor: card.color(), foregroundColor: Colors.white, title: Text(card.name)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [photoBox(card, 180), const SizedBox(height: 16), _name(), const SizedBox(height: 16), _stats(), const SizedBox(height: 24), _buttons(context)],
          ),
        ),
      ),
    );
  }
}
