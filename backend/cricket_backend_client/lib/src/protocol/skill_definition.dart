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

abstract class SkillDefinition implements _i1.SerializableModel {
  SkillDefinition._({
    this.id,
    this.skillId,
    required this.skillName,
    required this.category,
    required this.visibility,
    required this.trainable,
    required this.changesWithMatches,
    required this.decaysIfNotTrained,
    required this.permanent,
    required this.displayDivisor,
    this.description,
  });

  factory SkillDefinition({
    int? id,
    int? skillId,
    required String skillName,
    required String category,
    required String visibility,
    required bool trainable,
    required bool changesWithMatches,
    required bool decaysIfNotTrained,
    required bool permanent,
    required int displayDivisor,
    String? description,
  }) = _SkillDefinitionImpl;

  factory SkillDefinition.fromJson(Map<String, dynamic> jsonSerialization) {
    return SkillDefinition(
      id: jsonSerialization['id'] as int?,
      skillId: jsonSerialization['skillId'] as int?,
      skillName: jsonSerialization['skillName'] as String,
      category: jsonSerialization['category'] as String,
      visibility: jsonSerialization['visibility'] as String,
      trainable: jsonSerialization['trainable'] as bool,
      changesWithMatches: jsonSerialization['changesWithMatches'] as bool,
      decaysIfNotTrained: jsonSerialization['decaysIfNotTrained'] as bool,
      permanent: jsonSerialization['permanent'] as bool,
      displayDivisor: jsonSerialization['displayDivisor'] as int,
      description: jsonSerialization['description'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? skillId;

  String skillName;

  String category;

  String visibility;

  bool trainable;

  bool changesWithMatches;

  bool decaysIfNotTrained;

  bool permanent;

  int displayDivisor;

  String? description;

  /// Returns a shallow copy of this [SkillDefinition]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SkillDefinition copyWith({
    int? id,
    int? skillId,
    String? skillName,
    String? category,
    String? visibility,
    bool? trainable,
    bool? changesWithMatches,
    bool? decaysIfNotTrained,
    bool? permanent,
    int? displayDivisor,
    String? description,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SkillDefinition',
      if (id != null) 'id': id,
      if (skillId != null) 'skillId': skillId,
      'skillName': skillName,
      'category': category,
      'visibility': visibility,
      'trainable': trainable,
      'changesWithMatches': changesWithMatches,
      'decaysIfNotTrained': decaysIfNotTrained,
      'permanent': permanent,
      'displayDivisor': displayDivisor,
      if (description != null) 'description': description,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SkillDefinitionImpl extends SkillDefinition {
  _SkillDefinitionImpl({
    int? id,
    int? skillId,
    required String skillName,
    required String category,
    required String visibility,
    required bool trainable,
    required bool changesWithMatches,
    required bool decaysIfNotTrained,
    required bool permanent,
    required int displayDivisor,
    String? description,
  }) : super._(
         id: id,
         skillId: skillId,
         skillName: skillName,
         category: category,
         visibility: visibility,
         trainable: trainable,
         changesWithMatches: changesWithMatches,
         decaysIfNotTrained: decaysIfNotTrained,
         permanent: permanent,
         displayDivisor: displayDivisor,
         description: description,
       );

  /// Returns a shallow copy of this [SkillDefinition]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SkillDefinition copyWith({
    Object? id = _Undefined,
    Object? skillId = _Undefined,
    String? skillName,
    String? category,
    String? visibility,
    bool? trainable,
    bool? changesWithMatches,
    bool? decaysIfNotTrained,
    bool? permanent,
    int? displayDivisor,
    Object? description = _Undefined,
  }) {
    return SkillDefinition(
      id: id is int? ? id : this.id,
      skillId: skillId is int? ? skillId : this.skillId,
      skillName: skillName ?? this.skillName,
      category: category ?? this.category,
      visibility: visibility ?? this.visibility,
      trainable: trainable ?? this.trainable,
      changesWithMatches: changesWithMatches ?? this.changesWithMatches,
      decaysIfNotTrained: decaysIfNotTrained ?? this.decaysIfNotTrained,
      permanent: permanent ?? this.permanent,
      displayDivisor: displayDivisor ?? this.displayDivisor,
      description: description is String? ? description : this.description,
    );
  }
}
