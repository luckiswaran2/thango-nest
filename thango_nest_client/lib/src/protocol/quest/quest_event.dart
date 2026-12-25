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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:thango_nest_client/src/protocol/protocol.dart' as _ieft9w7m;
import '../quest/quest_guess.dart' as _iwlkxok0;
import '../quest/quest_snapshot.dart' as _icjda1na;

abstract class QuestEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestEvent._({
    required this.eventType,
    required this.sessionId,
    required this.version,
    required this.timestamp,
    this.snapshot,
    this.guess,
  });

  factory QuestEvent({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _icjda1na.QuestSnapshot? snapshot,
    _iwlkxok0.QuestGuess? guess,
  }) = _QuestEventImpl;

  factory QuestEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestEvent(
      eventType: jsonSerialization['eventType'] as String,
      sessionId: jsonSerialization['sessionId'] as int,
      version: jsonSerialization['version'] as int,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_icjda1na.QuestSnapshot>(
              jsonSerialization['snapshot'],
            ),
      guess: jsonSerialization['guess'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_iwlkxok0.QuestGuess>(
              jsonSerialization['guess'],
            ),
    );
  }

  String eventType;

  int sessionId;

  int version;

  DateTime timestamp;

  _icjda1na.QuestSnapshot? snapshot;

  _iwlkxok0.QuestGuess? guess;

  /// Returns a shallow copy of this [QuestEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _icjda1na.QuestSnapshot? snapshot = const _UndefinedQuestEvent$snapshot(),
    _iwlkxok0.QuestGuess? guess = const _UndefinedQuestEvent$guess(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJson(),
      if (guess != null) 'guess': guess?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJsonForProtocol(),
      if (guess != null) 'guess': guess?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedQuestEvent$snapshot extends _isc.UndefinedSentinel
    implements _icjda1na.QuestSnapshot {
  const _UndefinedQuestEvent$snapshot();
}

class _UndefinedQuestEvent$guess extends _isc.UndefinedSentinel
    implements _iwlkxok0.QuestGuess {
  const _UndefinedQuestEvent$guess();
}

class _QuestEventImpl extends QuestEvent {
  _QuestEventImpl({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _icjda1na.QuestSnapshot? snapshot,
    _iwlkxok0.QuestGuess? guess,
  }) : super._(
         eventType: eventType,
         sessionId: sessionId,
         version: version,
         timestamp: timestamp,
         snapshot: snapshot,
         guess: guess,
       );

  /// Returns a shallow copy of this [QuestEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _icjda1na.QuestSnapshot? snapshot = const _UndefinedQuestEvent$snapshot(),
    _iwlkxok0.QuestGuess? guess = const _UndefinedQuestEvent$guess(),
  }) {
    return QuestEvent(
      eventType: eventType ?? this.eventType,
      sessionId: sessionId ?? this.sessionId,
      version: version ?? this.version,
      timestamp: timestamp ?? this.timestamp,
      snapshot: snapshot is _isc.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
      guess: guess is _isc.UndefinedSentinel ? this.guess?.copyWith() : guess,
    );
  }
}
