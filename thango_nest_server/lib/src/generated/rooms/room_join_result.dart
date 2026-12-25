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
import '../rooms/participant.dart' as _ik6ssupp;
import '../rooms/room_snapshot.dart' as _ighyqxff;

abstract class RoomJoinResult
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RoomJoinResult._({
    required this.sessionToken,
    required this.participant,
    required this.snapshot,
  });

  factory RoomJoinResult({
    required String sessionToken,
    required _ik6ssupp.Participant participant,
    required _ighyqxff.RoomSnapshot snapshot,
  }) = _RoomJoinResultImpl;

  factory RoomJoinResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomJoinResult(
      sessionToken: jsonSerialization['sessionToken'] as String,
      participant: _ib1vjq76.Protocol().deserialize<_ik6ssupp.Participant>(
        jsonSerialization['participant'],
      ),
      snapshot: _ib1vjq76.Protocol().deserialize<_ighyqxff.RoomSnapshot>(
        jsonSerialization['snapshot'],
      ),
    );
  }

  String sessionToken;

  _ik6ssupp.Participant participant;

  _ighyqxff.RoomSnapshot snapshot;

  /// Returns a shallow copy of this [RoomJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomJoinResult copyWith({
    String? sessionToken,
    _ik6ssupp.Participant? participant,
    _ighyqxff.RoomSnapshot? snapshot,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomJoinResult',
      'sessionToken': sessionToken,
      'participant': participant.toJson(),
      'snapshot': snapshot.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomJoinResult',
      'sessionToken': sessionToken,
      'participant': participant.toJsonForProtocol(),
      'snapshot': snapshot.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RoomJoinResultImpl extends RoomJoinResult {
  _RoomJoinResultImpl({
    required String sessionToken,
    required _ik6ssupp.Participant participant,
    required _ighyqxff.RoomSnapshot snapshot,
  }) : super._(
         sessionToken: sessionToken,
         participant: participant,
         snapshot: snapshot,
       );

  /// Returns a shallow copy of this [RoomJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomJoinResult copyWith({
    String? sessionToken,
    _ik6ssupp.Participant? participant,
    _ighyqxff.RoomSnapshot? snapshot,
  }) {
    return RoomJoinResult(
      sessionToken: sessionToken ?? this.sessionToken,
      participant: participant ?? this.participant.copyWith(),
      snapshot: snapshot ?? this.snapshot.copyWith(),
    );
  }
}
