import 'package:serverpod/serverpod.dart';
import '../../generated/protocol.dart';

class PlayerGenerator {
  Future<void> generateOne(Session session) async {
    // 1. Create a player
    var player = Player(
      fullName: _randomName(),
      dateOfBirth: DateTime(1990 + _rand(10), _rand(12) + 1, _rand(28) + 1),
      battingStyle: 'Right-hand bat',
      bowlingStyle: 'Right-arm medium',
    );

    player = await Player.db.insertRow(session, player);

    // 2. Load all skill definitions
    var skills = await SkillDefinition.db.find(session);

    // 3. Assign random values
    for (var skill in skills) {
      var ps = PlayerSkill(
        playerId: player.playerId!,
        skillId: skill.skillId!,
        value1000: _rand(1000),
      );
      await PlayerSkill.db.insertRow(session, ps);
    }
  }

  int _rand(int max) => (DateTime.now().microsecondsSinceEpoch % max);

  String _randomName() {
    const first = ['Arun', 'James', 'Liam', 'Ravi', 'Marcus', 'Tom'];
    const last = ['Patel', 'Smith', 'Khan', 'Taylor', 'Singh', 'Brown'];
    return '${first[_rand(first.length)]} ${last[_rand(last.length)]}';
  }
}
