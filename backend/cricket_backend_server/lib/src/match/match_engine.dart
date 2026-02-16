import 'package:serverpod/serverpod.dart';
import '../generated/match_balls.dart';

class MatchEngine {
  final int matchId;
  final int battingTeamId;
  final int bowlingTeamId;
  final List<int> battingOrder; // 11 player IDs
  final List<int> bowlingOrder; // bowlers in order

  MatchEngine({
    required this.matchId,
    required this.battingTeamId,
    required this.bowlingTeamId,
    required this.battingOrder,
    required this.bowlingOrder,
  });

  List<MatchBall> simulateInnings({
    required int inningsNumber,
    required List<String> scriptedOutcomes,
  }) {
    final balls = <MatchBall>[];

    int striker = battingOrder[0];
    int nonStriker = battingOrder[1];
    int nextBatterIndex = 2;

    int bowlerIndex = 0;
    int totalRuns = 0;
    int totalWickets = 0;
    int gameTime = 0; // seconds
    int outcomeIndex = 0;
    int ballsBowledInInnings = 0;

    for (int over = 0; over < 20; over++) {
      int legalBalls = 0;
      int bowler = bowlingOrder[bowlerIndex % bowlingOrder.length];
      bowlerIndex++;

      while (legalBalls < 6 && outcomeIndex < scriptedOutcomes.length) {
        final outcome = scriptedOutcomes[outcomeIndex++];

        int runsBatter = 0;
        int runsExtras = 0;
        String? extraType;
        bool isWicket = false;
        String? wicketType;

        // --- Outcome decoding ---
        switch (outcome) {
          case "0":
          case "1":
          case "2":
          case "3":
          case "4":
          case "6":
            runsBatter = int.parse(outcome);
            legalBalls++;
            break;

          case "W":
            isWicket = true;
            wicketType = "bowled";
            legalBalls++;
            break;

          case "nb":
            runsExtras = 1;
            extraType = "nb";
            break;

          case "w":
            runsExtras = 1;
            extraType = "w";
            break;

          case "lb1":
          case "lb2":
          case "lb3":
          case "lb4":
            runsExtras = int.parse(outcome.substring(2));
            extraType = "lb";
            legalBalls++;
            break;

          case "b1":
          case "b2":
          case "b3":
          case "b4":
            runsExtras = int.parse(outcome.substring(1));
            extraType = "b";
            legalBalls++;
            break;

          case "nb1":
          case "nb2":
          case "nb3":
          case "nb4":
          case "nb6":
            runsExtras = 1;
            extraType = "nb";
            runsBatter = int.parse(outcome.substring(2));
            break;

          case "nblb1":
          case "nblb2":
          case "nblb3":
          case "nblb4":
            runsExtras = 1 + int.parse(outcome.substring(4));
            extraType = "lb";
            break;

          case "nbb1":
          case "nbb2":
          case "nbb3":
          case "nbb4":
            runsExtras = 1 + int.parse(outcome.substring(3));
            extraType = "b";
            break;
        }

        // --- Totals ---
        totalRuns += runsBatter + runsExtras;
        if (isWicket) totalWickets++;

        // --- Strike rotation (bat runs) ---
        if (runsBatter % 2 == 1) {
          final tmp = striker;
          striker = nonStriker;
          nonStriker = tmp;
        }

        // --- Strike rotation (LB/B on legal balls) ---
        if (extraType != null &&
            extraType != "nb" &&
            extraType != "w" &&
            (runsExtras % 2 == 1)) {
          final tmp = striker;
          striker = nonStriker;
          nonStriker = tmp;
        }

        // --- Wicket handling (simple: striker out) ---
        if (isWicket) {
          striker = battingOrder[nextBatterIndex++];
        }

        // --- Record ball ---
        ballsBowledInInnings++;
        balls.add(MatchBall(
          matchId: matchId,
          inningsNumber: inningsNumber,
          overNumber: over,
          ballNumber: legalBalls - 1,
          battingTeamId: battingTeamId,
          bowlingTeamId: bowlingTeamId,
          strikerId: striker,
          nonStrikerId: nonStriker,
          bowlerId: bowler,
          runsBatter: runsBatter,
          runsExtras: runsExtras,
          extraType: extraType,
          isWicket: isWicket,
          wicketType: wicketType,
          fielderId: null,
          totalRunsAfterBall: totalRuns,
          totalWicketsAfterBall: totalWickets,
          ballsBowledInInnings: ballsBowledInInnings,
          gameTimeSeconds: gameTime,
          commentary: null,
        ));

        // --- Game time progression ---
        gameTime += 25; // 25s per ball
      }

      // End of over: rotate strike
      final tmp = striker;
      striker = nonStriker;
      nonStriker = tmp;

      // Over break
      gameTime += 30;
    }

    return balls;
  }
}
