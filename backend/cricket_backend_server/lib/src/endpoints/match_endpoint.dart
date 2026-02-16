import 'package:serverpod/serverpod.dart';
import '../match/match_engine.dart';
import '../generated/protocol.dart'; // MatchBall etc.

class MatchEndpoint extends Endpoint {
  Future<int> simulateMatch(Session session, {
    required int matchId,
    required int teamAId,
    required int teamBId,
    required List<int> teamABattingOrder,
    required List<int> teamBBattingOrder,
    required List<int> teamABowlingOrder,
    required List<int> teamBBowlingOrder,
    required List<String> innings1Outcomes,
    required List<String> innings2Outcomes,
  }) async {
    final engine1 = MatchEngine(
      matchId: matchId,
      battingTeamId: teamAId,
      bowlingTeamId: teamBId,
      battingOrder: teamABattingOrder,
      bowlingOrder: teamBBowlingOrder,
    );

    final innings1Balls = engine1.simulateInnings(
      inningsNumber: 1,
      scriptedOutcomes: innings1Outcomes,
    );

    final engine2 = MatchEngine(
      matchId: matchId,
      battingTeamId: teamBId,
      bowlingTeamId: teamAId,
      battingOrder: teamBBattingOrder,
      bowlingOrder: teamABowlingOrder,
    );

    final innings2Balls = engine2.simulateInnings(
      inningsNumber: 2,
      scriptedOutcomes: innings2Outcomes,
    );

    final allBalls = <MatchBall>[
      ...innings1Balls,
      ...innings2Balls,
    ];

    await MatchBall.db.insert(session, allBalls);
    return matchId;
  }
}
