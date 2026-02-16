
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class SeedEndpoint extends Endpoint {
  Future<String> run(Session session) async {
    // 1. Create 8 users
    for (var i = 1; i <= 8; i++) {
      var user = User(
        username: 'user$i',
        email: 'user$i@example.com',
        passwordHash: 'placeholder',
      );
      var insertedUser = await User.db.insertRow(session, user);

      // await User.db.insertRow(session, user);

      // 2. Create a team for each user
      var team = Team(
        userId: insertedUser.id!,
        //userId: user.userId!,
        teamName: 'Team $i',
        location: 'Location $i',
      );
      await Team.db.insertRow(session, team);
    }

    // 3. Create 1000 players
    for (var i = 1; i <= 1000; i++) {
      var player = Player(
        fullName: 'Player $i',
      );
      await Player.db.insertRow(session, player);
    }

    return 'Seed complete';
  }
}
