/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class MatchBall implements _i1.SerializableModel {
  MatchBall._({
    this.id,
    this.ballId,
    required this.matchId,
    required this.inningsNumber,
    required this.overNumber,
    required this.ballNumber,
    required this.battingTeamId,
    required this.bowlingTeamId,
    required this.strikerId,
    required this.nonStrikerId,
    required this.bowlerId,
    required this.runsBatter,
    required this.runsExtras,
    this.extraType,
    required this.isWicket,
    this.wicketType,
    this.fielderId,
    required this.totalRunsAfterBall,
    required this.totalWicketsAfterBall,
    required this.ballsBowledInInnings,
    required this.gameTimeSeconds,
    this.commentary,
  });

  factory MatchBall({
    int? id,
    int? ballId,
    required int matchId,
    required int inningsNumber,
    required int overNumber,
    required int ballNumber,
    required int battingTeamId,
    required int bowlingTeamId,
    required int strikerId,
    required int nonStrikerId,
    required int bowlerId,
    required int runsBatter,
    required int runsExtras,
    String? extraType,
    required bool isWicket,
    String? wicketType,
    int? fielderId,
    required int totalRunsAfterBall,
    required int totalWicketsAfterBall,
    required int ballsBowledInInnings,
    required int gameTimeSeconds,
    String? commentary,
  }) = _MatchBallImpl;

  factory MatchBall.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchBall(
      id: jsonSerialization['id'] as int?,
      ballId: jsonSerialization['ballId'] as int?,
      matchId: jsonSerialization['matchId'] as int,
      inningsNumber: jsonSerialization['inningsNumber'] as int,
      overNumber: jsonSerialization['overNumber'] as int,
      ballNumber: jsonSerialization['ballNumber'] as int,
      battingTeamId: jsonSerialization['battingTeamId'] as int,
      bowlingTeamId: jsonSerialization['bowlingTeamId'] as int,
      strikerId: jsonSerialization['strikerId'] as int,
      nonStrikerId: jsonSerialization['nonStrikerId'] as int,
      bowlerId: jsonSerialization['bowlerId'] as int,
      runsBatter: jsonSerialization['runsBatter'] as int,
      runsExtras: jsonSerialization['runsExtras'] as int,
      extraType: jsonSerialization['extraType'] as String?,
      isWicket: jsonSerialization['isWicket'] as bool,
      wicketType: jsonSerialization['wicketType'] as String?,
      fielderId: jsonSerialization['fielderId'] as int?,
      totalRunsAfterBall: jsonSerialization['totalRunsAfterBall'] as int,
      totalWicketsAfterBall: jsonSerialization['totalWicketsAfterBall'] as int,
      ballsBowledInInnings: jsonSerialization['ballsBowledInInnings'] as int,
      gameTimeSeconds: jsonSerialization['gameTimeSeconds'] as int,
      commentary: jsonSerialization['commentary'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? ballId;

  int matchId;

  int inningsNumber;

  int overNumber;

  int ballNumber;

  int battingTeamId;

  int bowlingTeamId;

  int strikerId;

  int nonStrikerId;

  int bowlerId;

  int runsBatter;

  int runsExtras;

  String? extraType;

  bool isWicket;

  String? wicketType;

  int? fielderId;

  int totalRunsAfterBall;

  int totalWicketsAfterBall;

  int ballsBowledInInnings;

  int gameTimeSeconds;

  String? commentary;

  /// Returns a shallow copy of this [MatchBall]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MatchBall copyWith({
    int? id,
    int? ballId,
    int? matchId,
    int? inningsNumber,
    int? overNumber,
    int? ballNumber,
    int? battingTeamId,
    int? bowlingTeamId,
    int? strikerId,
    int? nonStrikerId,
    int? bowlerId,
    int? runsBatter,
    int? runsExtras,
    String? extraType,
    bool? isWicket,
    String? wicketType,
    int? fielderId,
    int? totalRunsAfterBall,
    int? totalWicketsAfterBall,
    int? ballsBowledInInnings,
    int? gameTimeSeconds,
    String? commentary,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchBall',
      if (id != null) 'id': id,
      if (ballId != null) 'ballId': ballId,
      'matchId': matchId,
      'inningsNumber': inningsNumber,
      'overNumber': overNumber,
      'ballNumber': ballNumber,
      'battingTeamId': battingTeamId,
      'bowlingTeamId': bowlingTeamId,
      'strikerId': strikerId,
      'nonStrikerId': nonStrikerId,
      'bowlerId': bowlerId,
      'runsBatter': runsBatter,
      'runsExtras': runsExtras,
      if (extraType != null) 'extraType': extraType,
      'isWicket': isWicket,
      if (wicketType != null) 'wicketType': wicketType,
      if (fielderId != null) 'fielderId': fielderId,
      'totalRunsAfterBall': totalRunsAfterBall,
      'totalWicketsAfterBall': totalWicketsAfterBall,
      'ballsBowledInInnings': ballsBowledInInnings,
      'gameTimeSeconds': gameTimeSeconds,
      if (commentary != null) 'commentary': commentary,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MatchBallImpl extends MatchBall {
  _MatchBallImpl({
    int? id,
    int? ballId,
    required int matchId,
    required int inningsNumber,
    required int overNumber,
    required int ballNumber,
    required int battingTeamId,
    required int bowlingTeamId,
    required int strikerId,
    required int nonStrikerId,
    required int bowlerId,
    required int runsBatter,
    required int runsExtras,
    String? extraType,
    required bool isWicket,
    String? wicketType,
    int? fielderId,
    required int totalRunsAfterBall,
    required int totalWicketsAfterBall,
    required int ballsBowledInInnings,
    required int gameTimeSeconds,
    String? commentary,
  }) : super._(
         id: id,
         ballId: ballId,
         matchId: matchId,
         inningsNumber: inningsNumber,
         overNumber: overNumber,
         ballNumber: ballNumber,
         battingTeamId: battingTeamId,
         bowlingTeamId: bowlingTeamId,
         strikerId: strikerId,
         nonStrikerId: nonStrikerId,
         bowlerId: bowlerId,
         runsBatter: runsBatter,
         runsExtras: runsExtras,
         extraType: extraType,
         isWicket: isWicket,
         wicketType: wicketType,
         fielderId: fielderId,
         totalRunsAfterBall: totalRunsAfterBall,
         totalWicketsAfterBall: totalWicketsAfterBall,
         ballsBowledInInnings: ballsBowledInInnings,
         gameTimeSeconds: gameTimeSeconds,
         commentary: commentary,
       );

  /// Returns a shallow copy of this [MatchBall]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MatchBall copyWith({
    Object? id = _Undefined,
    Object? ballId = _Undefined,
    int? matchId,
    int? inningsNumber,
    int? overNumber,
    int? ballNumber,
    int? battingTeamId,
    int? bowlingTeamId,
    int? strikerId,
    int? nonStrikerId,
    int? bowlerId,
    int? runsBatter,
    int? runsExtras,
    Object? extraType = _Undefined,
    bool? isWicket,
    Object? wicketType = _Undefined,
    Object? fielderId = _Undefined,
    int? totalRunsAfterBall,
    int? totalWicketsAfterBall,
    int? ballsBowledInInnings,
    int? gameTimeSeconds,
    Object? commentary = _Undefined,
  }) {
    return MatchBall(
      id: id is int? ? id : this.id,
      ballId: ballId is int? ? ballId : this.ballId,
      matchId: matchId ?? this.matchId,
      inningsNumber: inningsNumber ?? this.inningsNumber,
      overNumber: overNumber ?? this.overNumber,
      ballNumber: ballNumber ?? this.ballNumber,
      battingTeamId: battingTeamId ?? this.battingTeamId,
      bowlingTeamId: bowlingTeamId ?? this.bowlingTeamId,
      strikerId: strikerId ?? this.strikerId,
      nonStrikerId: nonStrikerId ?? this.nonStrikerId,
      bowlerId: bowlerId ?? this.bowlerId,
      runsBatter: runsBatter ?? this.runsBatter,
      runsExtras: runsExtras ?? this.runsExtras,
      extraType: extraType is String? ? extraType : this.extraType,
      isWicket: isWicket ?? this.isWicket,
      wicketType: wicketType is String? ? wicketType : this.wicketType,
      fielderId: fielderId is int? ? fielderId : this.fielderId,
      totalRunsAfterBall: totalRunsAfterBall ?? this.totalRunsAfterBall,
      totalWicketsAfterBall:
          totalWicketsAfterBall ?? this.totalWicketsAfterBall,
      ballsBowledInInnings: ballsBowledInInnings ?? this.ballsBowledInInnings,
      gameTimeSeconds: gameTimeSeconds ?? this.gameTimeSeconds,
      commentary: commentary is String? ? commentary : this.commentary,
    );
  }
}
