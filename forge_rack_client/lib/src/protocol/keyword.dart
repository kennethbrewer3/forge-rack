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

abstract class Keyword implements _i1.SerializableModel {
  Keyword._({
    this.id,
    required this.value,
    required this.createdAt,
  });

  factory Keyword({
    int? id,
    required String value,
    required DateTime createdAt,
  }) = _KeywordImpl;

  factory Keyword.fromJson(Map<String, dynamic> jsonSerialization) {
    return Keyword(
      id: jsonSerialization['id'] as int?,
      value: jsonSerialization['value'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String value;

  DateTime createdAt;

  /// Returns a shallow copy of this [Keyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Keyword copyWith({
    int? id,
    String? value,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Keyword',
      if (id != null) 'id': id,
      'value': value,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _KeywordImpl extends Keyword {
  _KeywordImpl({
    int? id,
    required String value,
    required DateTime createdAt,
  }) : super._(
         id: id,
         value: value,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Keyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Keyword copyWith({
    Object? id = _Undefined,
    String? value,
    DateTime? createdAt,
  }) {
    return Keyword(
      id: id is int? ? id : this.id,
      value: value ?? this.value,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
