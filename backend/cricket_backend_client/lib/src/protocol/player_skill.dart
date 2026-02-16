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

abstract class PlayerSkill implements _i1.SerializableModel {
  PlayerSkill._({
    this.id,
    required this.playerId,
    required this.skillId,
    required this.value1000,
    this.lastUpdated,
  });

  factory PlayerSkill({
    int? id,
    required int playerId,
    required int skillId,
    required int value1000,
    DateTime? lastUpdated,
  }) = _PlayerSkillImpl;

  factory PlayerSkill.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerSkill(
      id: jsonSerialization['id'] as int?,
      playerId: jsonSerialization['playerId'] as int,
      skillId: jsonSerialization['skillId'] as int,
      value1000: jsonSerialization['value1000'] as int,
      lastUpdated: jsonSerialization['lastUpdated'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastUpdated'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int playerId;

  int skillId;

  int value1000;

  DateTime? lastUpdated;

  /// Returns a shallow copy of this [PlayerSkill]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PlayerSkill copyWith({
    int? id,
    int? playerId,
    int? skillId,
    int? value1000,
    DateTime? lastUpdated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerSkill',
      if (id != null) 'id': id,
      'playerId': playerId,
      'skillId': skillId,
      'value1000': value1000,
      if (lastUpdated != null) 'lastUpdated': lastUpdated?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayerSkillImpl extends PlayerSkill {
  _PlayerSkillImpl({
    int? id,
    required int playerId,
    required int skillId,
    required int value1000,
    DateTime? lastUpdated,
  }) : super._(
         id: id,
         playerId: playerId,
         skillId: skillId,
         value1000: value1000,
         lastUpdated: lastUpdated,
       );

  /// Returns a shallow copy of this [PlayerSkill]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PlayerSkill copyWith({
    Object? id = _Undefined,
    int? playerId,
    int? skillId,
    int? value1000,
    Object? lastUpdated = _Undefined,
  }) {
    return PlayerSkill(
      id: id is int? ? id : this.id,
      playerId: playerId ?? this.playerId,
      skillId: skillId ?? this.skillId,
      value1000: value1000 ?? this.value1000,
      lastUpdated: lastUpdated is DateTime? ? lastUpdated : this.lastUpdated,
    );
  }
}
