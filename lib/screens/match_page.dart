import 'package:kora_clash/data/enums.dart';
import 'package:kora_clash/models/player.dart';
import 'package:kora_clash/models/team.dart';
import 'package:material_ui/material_ui.dart';

class MatchScreen extends StatefulWidget {
  final Team me;
  final Team cpu;
  const MatchScreen({super.key, required this.me, required this.cpu});

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  int myGoals = 0;
  int cpuGoals = 0;
  int turn = 1;
  List<String> log = [];

  // one attack: dribble, then shoot. Returns true for a goal
  bool _attack(Team attacking, Team defending) {
    String who = attacking.striker.name;
    if (attacking.striker.dribble(defending.defender) == DuelResult.tackled) {
      log.insert(0, '🦵 $who is tackled by ${defending.defender.name}');
      return false;
    }
    if (attacking.striker.shoot(defending.keeper) == ShotResult.saved) {
      log.insert(0, '🧤 ${defending.keeper.name} saves the shot of $who');
      return false;
    }
    log.insert(0, '⚽ GOAL by $who!');
    return true;
  }

  void _playTurn() {
    setState(() {
      if (_attack(widget.me, widget.cpu)) {
        myGoals++;
      }
      if (_attack(widget.cpu, widget.me)) {
        cpuGoals++;
      }
      turn++;
    });
  }

  void _penalty() {
    setState(() {
      bool myScore = widget.me.striker.penalty(widget.cpu.keeper) == ShotResult.goal;
      bool cpuScore = widget.cpu.striker.penalty(widget.me.keeper) == ShotResult.goal;
      log.insert(0, '🎯 Penalty: me ${myScore ? 'scores' : 'misses'}, CPU ${cpuScore ? 'scores' : 'misses'}');
      if (myScore) {
        myGoals++;
      }
      if (cpuScore) {
        cpuGoals++;
      }
    });
  }

  void _reset() {
    setState(() {
      myGoals = 0;
      cpuGoals = 0;
      turn = 1;
      log = [];
    });
  }

  Widget _teamList(Team team) {
    List<Player> players = [team.striker, team.defender, team.keeper];
    return Column(
      children: [
        for (Player p in players) Text('${p.flag.emoji} ${p.name}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _bottom() {
    if (turn <= 5) {
      return ElevatedButton(onPressed: _playTurn, child: Text('⚽ Attack ($turn/5)'));
    }
    if (myGoals == cpuGoals) {
      return ElevatedButton(onPressed: _penalty, child: const Text('🎯 Penalty'));
    }
    String result = myGoals > cpuGoals ? '🏆 You win $myGoals : $cpuGoals' : '😢 CPU wins $cpuGoals : $myGoals';
    return Column(
      children: [
        Text(result, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        ElevatedButton(onPressed: _reset, child: const Text('🔁 Play again')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade900,
      appBar: AppBar(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, title: const Text('Match')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.green.shade700, borderRadius: BorderRadius.circular(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _teamList(widget.me),
                  Text('$myGoals : $cpuGoals', style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                  _teamList(widget.cpu),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _bottom(),
            const SizedBox(height: 12),
            Expanded(
              child: Column(
                children: [
                  for (String line in log) Text(line, style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
