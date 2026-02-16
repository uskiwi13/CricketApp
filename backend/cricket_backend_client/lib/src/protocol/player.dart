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

abstract class Player implements _i1.SerializableModel {
  Player._({
    this.id,
    this.playerId,
    this.teamId,
    required this.fullName,
    this.dateOfBirth,
    this.battingStyle,
    this.bowlingStyle,
    this.createdAt,
    this.updatedAt,
  });

  factory Player({
    int? id,
    int? playerId,
    int? teamId,
    required String fullName,
    DateTime? dateOfBirth,
    String? battingStyle,
    String? bowlingStyle,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PlayerImpl;

  factory Player.fromJson(Map<String, dynamic> jsonSerialization) {
    return Player(
      id: jsonSerialization['id'] as int?,
      playerId: jsonSerialization['playerId'] as int?,
      teamId: jsonSerialization['teamId'] as int?,
      fullName: jsonSerialization['fullName'] as String,
      dateOfBirth: jsonSerialization['dateOfBirth'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['dateOfBirth'],
            ),
      battingStyle: jsonSerialization['battingStyle'] as String?,
      bowlingStyle: jsonSerialization['bowlingStyle'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? playerId;

  int? teamId;

  String fullName;

  DateTime? dateOfBirth;

  String? battingStyle;

  String? bowlingStyle;

  DateTime? createdAt;

  DateTime? updatedAt;

  /// Returns a shallow copy of this [Player]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Player copyWith({
    int? id,
    int? playerId,
    int? teamId,
    String? fullName,
    DateTime? dateOfBirth,
    String? battingStyle,
    String? bowlingStyle,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Player',
      if (id != null) 'id': id,
      if (playerId != null) 'playerId': playerId,
      if (teamId != null) 'teamId': teamId,
      'fullName': fullName,
      if (dateOfBirth != null) 'dateOfBirth': dateOfBirth?.toJson(),
      if (battingStyle != null) 'battingStyle': battingStyle,
      if (bowlingStyle != null) 'bowlingStyle': bowlingStyle,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayerImpl extends Player {
  _PlayerImpl({
    int? id,
    int? playerId,
    int? teamId,
    required String fullName,
    DateTime? dateOfBirth,
    String? battingStyle,
    String? bowlingStyle,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         playerId: playerId,
         teamId: teamId,
         fullName: fullName,
         dateOfBirth: dateOfBirth,
         battingStyle: battingStyle,
         bowlingStyle: bowlingStyle,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Player]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Player copyWith({
    Object? id = _Undefined,
    Object? playerId = _Undefined,
    Object? teamId = _Undefined,
    String? fullName,
    Object? dateOfBirth = _Undefined,
    Object? battingStyle = _Undefined,
    Object? bowlingStyle = _Undefined,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return Player(
      id: id is int? ? id : this.id,
      playerId: playerId is int? ? playerId : this.playerId,
      teamId: teamId is int? ? teamId : this.teamId,
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth is DateTime? ? dateOfBirth : this.dateOfBirth,
      battingStyle: battingStyle is String? ? battingStyle : this.battingStyle,
      bowlingStyle: bowlingStyle is String? ? bowlingStyle : this.bowlingStyle,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}
