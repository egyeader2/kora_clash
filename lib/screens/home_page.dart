import 'package:kora_clash/screens/card_page.dart';
import 'package:kora_clash/widgets/card_tile.dart';
import 'package:kora_clash/data/cards_data.dart';
import 'package:kora_clash/data/demo_teams.dart';
import 'package:kora_clash/screens/match_page.dart';
import 'package:kora_clash/models/player.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Player> mySquad = [];

  Future<void> _openCard(Player card) async {
    bool? picked = await Navigator.push(context, MaterialPageRoute(builder: (context) => CardPage(player: card)));
    if (!context.mounted) return; // the screen may be gone after the wait

    if (picked != true) {
      return; // Not now, or the back arrow (null)
    }
    if (mySquad.contains(card)) {
      _say('🙂 ${card.name} is already in your squad');
      return;
    }
    if (mySquad.length == 5) {
      _say('⛔ Your squad is full');
      return;
    }
    setState(() {
      mySquad.add(card);
    });
    _say('✅ ${card.name} joined your squad');
  }

  void _say(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  List<Widget> _renderCards() {
    List<Widget> cards = [];

    for (Player card in allCards) {
      cards.add(
        GestureDetector(
          onTap: () => _openCard(card),
          child: CardTile(player: card, picked: mySquad.contains(card)),
        ),
      );
    }
    return cards;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade900,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: Text(
          '⚽ Kora Clash   🧑‍🤝‍🧑 ${mySquad.length}/5',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => MatchScreen(me: myTeam(), cpu: cpuTeam()))),
            child: const Text('⚽ Play a match', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: GridView.count(crossAxisCount: 3, childAspectRatio: 0.57, padding: const EdgeInsets.all(12), crossAxisSpacing: 12, mainAxisSpacing: 12, children: _renderCards()),
    );
  }
}
