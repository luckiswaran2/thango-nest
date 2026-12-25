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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:thango_nest_server/src/generated/protocol.dart' as _ib1vjq76;
import '../tug/tug_session.dart' as _ix4cncgf;
import '../tug/tug_team_member.dart' as _ixr5toff;

abstract class TugSnapshot
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TugSnapshot._({
    required this.session,
    required this.members,
    required this.version,
  });

  factory TugSnapshot({
    required _ix4cncgf.TugSession session,
    required List<_ixr5toff.TugTeamMember> members,
    required int version,
  }) = _TugSnapshotImpl;

  factory TugSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugSnapshot(
      session: _ib1vjq76.Protocol().deserialize<_ix4cncgf.TugSession>(
        jsonSerialization['session'],
      ),
      members: _ib1vjq76.Protocol().deserialize<List<_ixr5toff.TugTeamMember>>(
        jsonSerialization['members'],
      ),
      version: jsonSerialization['version'] as int,
    );
  }

  _ix4cncgf.TugSession session;

  List<_ixr5toff.TugTeamMember> members;

  int version;

  /// Returns a shallow copy of this [TugSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TugSnapshot copyWith({
    _ix4cncgf.TugSession? session,
    List<_ixr5toff.TugTeamMember>? members,
    int? version,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugSnapshot',
      'session': session.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
      'version': version,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugSnapshot',
      'session': session.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'version': version,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TugSnapshotImpl extends TugSnapshot {
  _TugSnapshotImpl({
    required _ix4cncgf.TugSession session,
    required List<_ixr5toff.TugTeamMember> members,
    required int version,
  }) : super._(
         session: session,
         members: members,
         version: version,
       );

  /// Returns a shallow copy of this [TugSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TugSnapshot copyWith({
    _ix4cncgf.TugSession? session,
    List<_ixr5toff.TugTeamMember>? members,
    int? version,
  }) {
    return TugSnapshot(
      session: session ?? this.session.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
      version: version ?? this.version,
    );
  }
}
