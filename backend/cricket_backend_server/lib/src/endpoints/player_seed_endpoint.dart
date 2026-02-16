import 'package:serverpod/serverpod.dart';
import '../modules/player_generator/player_generator.dart';

class PlayerSeedEndpoint extends Endpoint {
  final generator = PlayerGenerator();

  Future<bool> generateBatch(Session session, int count) async {
    for (int i = 0; i < count; i++) {
      await generator.generateOne(session);
    }
    return true;
  }
}
