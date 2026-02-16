import 'dart:math';

class RandomOutcomeGenerator {
  static final _rng = Random();

  // Weighted distribution for legal balls
  static const _legal = [
    '0','0','0','0','0',   // dot balls common
    '1','1','1','1','1','1','1','1',
    '2','2','2',
    '3',
    '4','4','4',
    '6','6'
  ];

  // Extras (legal balls)
  static const _lb = ['lb1','lb2','lb3','lb4'];
  static const _b  = ['b1','b2','b3','b4'];

  // No-ball variations (illegal balls)
  static const _nbBat = ['nb1','nb2','nb3','nb4','nb6'];
  static const _nbLb  = ['nblb1','nblb2','nblb3','nblb4'];
  static const _nbB   = ['nbb1','nbb2','nbb3','nbb4'];

  static const _wides = ['w'];

  static const _nbOnly = ['nb'];

  static String randomOutcome() {
    final roll = _rng.nextInt(100);

    if (roll < 70) {
      // 70% legal scoring shots
      return _legal[_rng.nextInt(_legal.length)];
    } else if (roll < 80) {
      // 10% wides
      return _wides[_rng.nextInt(_wides.length)];
    } else if (roll < 88) {
      // 8% no-ball only
      return _nbOnly[_rng.nextInt(_nbOnly.length)];
    } else if (roll < 92) {
      // 4% no-ball + bat runs
      return _nbBat[_rng.nextInt(_nbBat.length)];
    } else if (roll < 96) {
      // 4% no-ball + LB
      return _nbLb[_rng.nextInt(_nbLb.length)];
    } else if (roll < 100) {
      // 4% no-ball + B
      return _nbB[_rng.nextInt(_nbB.length)];
    }

    return '0';
  }

  static List<String> generateInnings() {
    final outcomes = <String>[];
    int legalBalls = 0;

    while (legalBalls < 120) {
      final o = randomOutcome();
      outcomes.add(o);

      // wides and no-balls do NOT count as legal
      if (o == 'w' || o.startsWith('nb')) continue;

      legalBalls++;
    }

    return outcomes;
  }
}
