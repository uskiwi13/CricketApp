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

abstract class Team implements _i1.SerializableModel {
  Team._({
    this.id,
    this.teamId,
    this.userId,
    required this.teamName,
    this.location,
    this.createdAt,
  });

  factory Team({
    int? id,
    int? teamId,
    int? userId,
    required String teamName,
    String? location,
    DateTime? createdAt,
  }) = _TeamImpl;

  factory Team.fromJson(Map<String, dynamic> jsonSerialization) {
    return Team(
      id: jsonSerialization['id'] as int?,
      teamId: jsonSerialization['teamId'] as int?,
      userId: jsonSerialization['userId'] as int?,
      teamName: jsonSerialization['teamName'] as String,
      location: jsonSerialization['location'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? teamId;

  int? userId;

  String teamName;

  String? location;

  DateTime? createdAt;

  /// Returns a shallow copy of this [Team]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Team copyWith({
    int? id,
    int? teamId,
    int? userId,
    String? teamName,
    String? location,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Team',
      if (id != null) 'id': id,
      if (teamId != null) 'teamId': teamId,
      if (userId != null) 'userId': userId,
      'teamName': teamName,
      if (location != null) 'location': location,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeamImpl extends Team {
  _TeamImpl({
    int? id,
    int? teamId,
    int? userId,
    required String teamName,
    String? location,
    DateTime? createdAt,
  }) : super._(
         id: id,
         teamId: teamId,
         userId: userId,
         teamName: teamName,
         location: location,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Team]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Team copyWith({
    Object? id = _Undefined,
    Object? teamId = _Undefined,
    Object? userId = _Undefined,
    String? teamName,
    Object? location = _Undefined,
    Object? createdAt = _Undefined,
  }) {
    return Team(
      id: id is int? ? id : this.id,
      teamId: teamId is int? ? teamId : this.teamId,
      userId: userId is int? ? userId : this.userId,
      teamName: teamName ?? this.teamName,
      location: location is String? ? location : this.location,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
    );
  }
}
