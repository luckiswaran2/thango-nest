/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:thango_nest_client/src/protocol/canvas/canvas_stroke.dart'
    as _ias1gi3s;
import 'package:thango_nest_client/src/protocol/quest/quest_clue.dart'
    as _icd3xnil;
import 'package:thango_nest_client/src/protocol/rooms/participant.dart'
    as _iqltal3w;
import 'package:thango_nest_client/src/protocol/spark/spark_transfer.dart'
    as _i5sr2xjk;
import 'package:thango_nest_client/src/protocol/tug/tug_team_member.dart'
    as _irfhopf8;
import 'canvas/canvas_assignment.dart' as _if4pnn7x;
import 'canvas/canvas_event.dart' as _i693ebet;
import 'canvas/canvas_session.dart' as _ixmmysif;
import 'canvas/canvas_snapshot.dart' as _ipkpzyxs;
import 'canvas/canvas_stroke.dart' as _ilk5xkbu;
import 'common/activity_status.dart' as _ihjol2ds;
import 'common/activity_type.dart' as _i860x2rq;
import 'common/participant_role.dart' as _i91jmr0d;
import 'common/room_status.dart' as _i4ly83lm;
import 'common/thango_exception.dart' as _i2vdgbne;
import 'concert/concert_event.dart' as _i9t34fa0;
import 'concert/concert_session.dart' as _it5cegs7;
import 'concert/concert_snapshot.dart' as _igtfooji;
import 'concert/concert_stream_event.dart' as _ie3k5vto;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'quest/quest_clue.dart' as _igby27od;
import 'quest/quest_event.dart' as _ie7m81z7;
import 'quest/quest_guess.dart' as _ign19bo1;
import 'quest/quest_session.dart' as _ivkwuu6y;
import 'quest/quest_snapshot.dart' as _ie0sz5e7;
import 'rooms/participant.dart' as _iz7iy81t;
import 'rooms/room.dart' as _ix383f3m;
import 'rooms/room_event.dart' as _i2zch034;
import 'rooms/room_join_result.dart' as _ia6o51qs;
import 'rooms/room_snapshot.dart' as _iqjf478o;
import 'spark/spark_event.dart' as _it5r4nij;
import 'spark/spark_session.dart' as _i9ehde7y;
import 'spark/spark_snapshot.dart' as _ipreptnt;
import 'spark/spark_transfer.dart' as _ig2zwpw8;
import 'tug/tug_event.dart' as _ij8z0ut9;
import 'tug/tug_input.dart' as _iqmqorjk;
import 'tug/tug_session.dart' as _iq7mh24l;
import 'tug/tug_snapshot.dart' as _ilryhx5a;
import 'tug/tug_team_member.dart' as _i2yiav7j;
export 'canvas/canvas_assignment.dart';
export 'canvas/canvas_event.dart';
export 'canvas/canvas_session.dart';
export 'canvas/canvas_snapshot.dart';
export 'canvas/canvas_stroke.dart';
export 'common/activity_status.dart';
export 'common/activity_type.dart';
export 'common/participant_role.dart';
export 'common/room_status.dart';
export 'common/thango_exception.dart';
export 'concert/concert_event.dart';
export 'concert/concert_session.dart';
export 'concert/concert_snapshot.dart';
export 'concert/concert_stream_event.dart';
export 'greetings/greeting.dart';
export 'quest/quest_clue.dart';
export 'quest/quest_event.dart';
export 'quest/quest_guess.dart';
export 'quest/quest_session.dart';
export 'quest/quest_snapshot.dart';
export 'rooms/participant.dart';
export 'rooms/room.dart';
export 'rooms/room_event.dart';
export 'rooms/room_join_result.dart';
export 'rooms/room_snapshot.dart';
export 'spark/spark_event.dart';
export 'spark/spark_session.dart';
export 'spark/spark_snapshot.dart';
export 'spark/spark_transfer.dart';
export 'tug/tug_event.dart';
export 'tug/tug_input.dart';
export 'tug/tug_session.dart';
export 'tug/tug_snapshot.dart';
export 'tug/tug_team_member.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_if4pnn7x.CanvasAssignment>,
          _isc.getType<_i693ebet.CanvasEvent>,
          _isc.getType<_ixmmysif.CanvasSession>,
          _isc.getType<_ipkpzyxs.CanvasSnapshot>,
          _isc.getType<_ilk5xkbu.CanvasStroke>,
          _isc.getType<_ihjol2ds.ActivityStatus>,
          _isc.getType<_i860x2rq.ActivityType>,
          _isc.getType<_i91jmr0d.ParticipantRole>,
          _isc.getType<_i4ly83lm.RoomStatus>,
          _isc.getType<_i2vdgbne.ThangoException>,
          _isc.getType<_i9t34fa0.ConcertEvent>,
          _isc.getType<_it5cegs7.ConcertSession>,
          _isc.getType<_igtfooji.ConcertSnapshot>,
          _isc.getType<_ie3k5vto.ConcertStreamEvent>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_igby27od.QuestClue>,
          _isc.getType<_ie7m81z7.QuestEvent>,
          _isc.getType<_ign19bo1.QuestGuess>,
          _isc.getType<_ivkwuu6y.QuestSession>,
          _isc.getType<_ie0sz5e7.QuestSnapshot>,
          _isc.getType<_iz7iy81t.Participant>,
          _isc.getType<_ix383f3m.Room>,
          _isc.getType<_i2zch034.RoomEvent>,
          _isc.getType<_ia6o51qs.RoomJoinResult>,
          _isc.getType<_iqjf478o.RoomSnapshot>,
          _isc.getType<_it5r4nij.SparkEvent>,
          _isc.getType<_i9ehde7y.SparkSession>,
          _isc.getType<_ipreptnt.SparkSnapshot>,
          _isc.getType<_ig2zwpw8.SparkTransfer>,
          _isc.getType<_ij8z0ut9.TugEvent>,
          _isc.getType<_iqmqorjk.TugInput>,
          _isc.getType<_iq7mh24l.TugSession>,
          _isc.getType<_ilryhx5a.TugSnapshot>,
          _isc.getType<_i2yiav7j.TugTeamMember>,
          _isc.getType<_if4pnn7x.CanvasAssignment?>,
          _isc.getType<_i693ebet.CanvasEvent?>,
          _isc.getType<_ixmmysif.CanvasSession?>,
          _isc.getType<_ipkpzyxs.CanvasSnapshot?>,
          _isc.getType<_ilk5xkbu.CanvasStroke?>,
          _isc.getType<_ihjol2ds.ActivityStatus?>,
          _isc.getType<_i860x2rq.ActivityType?>,
          _isc.getType<_i91jmr0d.ParticipantRole?>,
          _isc.getType<_i4ly83lm.RoomStatus?>,
          _isc.getType<_i2vdgbne.ThangoException?>,
          _isc.getType<_i9t34fa0.ConcertEvent?>,
          _isc.getType<_it5cegs7.ConcertSession?>,
          _isc.getType<_igtfooji.ConcertSnapshot?>,
          _isc.getType<_ie3k5vto.ConcertStreamEvent?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_igby27od.QuestClue?>,
          _isc.getType<_ie7m81z7.QuestEvent?>,
          _isc.getType<_ign19bo1.QuestGuess?>,
          _isc.getType<_ivkwuu6y.QuestSession?>,
          _isc.getType<_ie0sz5e7.QuestSnapshot?>,
          _isc.getType<_iz7iy81t.Participant?>,
          _isc.getType<_ix383f3m.Room?>,
          _isc.getType<_i2zch034.RoomEvent?>,
          _isc.getType<_ia6o51qs.RoomJoinResult?>,
          _isc.getType<_iqjf478o.RoomSnapshot?>,
          _isc.getType<_it5r4nij.SparkEvent?>,
          _isc.getType<_i9ehde7y.SparkSession?>,
          _isc.getType<_ipreptnt.SparkSnapshot?>,
          _isc.getType<_ig2zwpw8.SparkTransfer?>,
          _isc.getType<_ij8z0ut9.TugEvent?>,
          _isc.getType<_iqmqorjk.TugInput?>,
          _isc.getType<_iq7mh24l.TugSession?>,
          _isc.getType<_ilryhx5a.TugSnapshot?>,
          _isc.getType<_i2yiav7j.TugTeamMember?>,
          _isc.getType<List<_if4pnn7x.CanvasAssignment>>,
          _isc.getType<List<_ilk5xkbu.CanvasStroke>>,
          _isc.getType<List<_i9t34fa0.ConcertEvent>>,
          _isc.getType<List<_ign19bo1.QuestGuess>>,
          _isc.getType<List<_igby27od.QuestClue>>,
          _isc.getType<List<_iz7iy81t.Participant>>,
          _isc.getType<List<_ig2zwpw8.SparkTransfer>>,
          _isc.getType<List<_i2yiav7j.TugTeamMember>>,
          _isc.getType<List<_ias1gi3s.CanvasStroke>>,
          _isc.getType<List<_iqltal3w.Participant>>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_icd3xnil.QuestClue>>,
          _isc.getType<List<_i5sr2xjk.SparkTransfer>>,
          _isc.getType<List<_irfhopf8.TugTeamMember>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CanvasAssignment',
          'CanvasEvent',
          'CanvasSession',
          'CanvasSnapshot',
          'CanvasStroke',
          'ActivityStatus',
          'ActivityType',
          'ParticipantRole',
          'RoomStatus',
          'ThangoException',
          'ConcertEvent',
          'ConcertSession',
          'ConcertSnapshot',
          'ConcertStreamEvent',
          'Greeting',
          'QuestClue',
          'QuestEvent',
          'QuestGuess',
          'QuestSession',
          'QuestSnapshot',
          'Participant',
          'Room',
          'RoomEvent',
          'RoomJoinResult',
          'RoomSnapshot',
          'SparkEvent',
          'SparkSession',
          'SparkSnapshot',
          'SparkTransfer',
          'TugEvent',
          'TugInput',
          'TugSession',
          'TugSnapshot',
          'TugTeamMember',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _if4pnn7x.CanvasAssignment) {
      return _if4pnn7x.CanvasAssignment.fromJson(data) as T;
    }
    if (t == _i693ebet.CanvasEvent) {
      return _i693ebet.CanvasEvent.fromJson(data) as T;
    }
    if (t == _ixmmysif.CanvasSession) {
      return _ixmmysif.CanvasSession.fromJson(data) as T;
    }
    if (t == _ipkpzyxs.CanvasSnapshot) {
      return _ipkpzyxs.CanvasSnapshot.fromJson(data) as T;
    }
    if (t == _ilk5xkbu.CanvasStroke) {
      return _ilk5xkbu.CanvasStroke.fromJson(data) as T;
    }
    if (t == _ihjol2ds.ActivityStatus) {
      return _ihjol2ds.ActivityStatus.fromJson(data) as T;
    }
    if (t == _i860x2rq.ActivityType) {
      return _i860x2rq.ActivityType.fromJson(data) as T;
    }
    if (t == _i91jmr0d.ParticipantRole) {
      return _i91jmr0d.ParticipantRole.fromJson(data) as T;
    }
    if (t == _i4ly83lm.RoomStatus) {
      return _i4ly83lm.RoomStatus.fromJson(data) as T;
    }
    if (t == _i2vdgbne.ThangoException) {
      return _i2vdgbne.ThangoException.fromJson(data) as T;
    }
    if (t == _i9t34fa0.ConcertEvent) {
      return _i9t34fa0.ConcertEvent.fromJson(data) as T;
    }
    if (t == _it5cegs7.ConcertSession) {
      return _it5cegs7.ConcertSession.fromJson(data) as T;
    }
    if (t == _igtfooji.ConcertSnapshot) {
      return _igtfooji.ConcertSnapshot.fromJson(data) as T;
    }
    if (t == _ie3k5vto.ConcertStreamEvent) {
      return _ie3k5vto.ConcertStreamEvent.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _igby27od.QuestClue) {
      return _igby27od.QuestClue.fromJson(data) as T;
    }
    if (t == _ie7m81z7.QuestEvent) {
      return _ie7m81z7.QuestEvent.fromJson(data) as T;
    }
    if (t == _ign19bo1.QuestGuess) {
      return _ign19bo1.QuestGuess.fromJson(data) as T;
    }
    if (t == _ivkwuu6y.QuestSession) {
      return _ivkwuu6y.QuestSession.fromJson(data) as T;
    }
    if (t == _ie0sz5e7.QuestSnapshot) {
      return _ie0sz5e7.QuestSnapshot.fromJson(data) as T;
    }
    if (t == _iz7iy81t.Participant) {
      return _iz7iy81t.Participant.fromJson(data) as T;
    }
    if (t == _ix383f3m.Room) {
      return _ix383f3m.Room.fromJson(data) as T;
    }
    if (t == _i2zch034.RoomEvent) {
      return _i2zch034.RoomEvent.fromJson(data) as T;
    }
    if (t == _ia6o51qs.RoomJoinResult) {
      return _ia6o51qs.RoomJoinResult.fromJson(data) as T;
    }
    if (t == _iqjf478o.RoomSnapshot) {
      return _iqjf478o.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _it5r4nij.SparkEvent) {
      return _it5r4nij.SparkEvent.fromJson(data) as T;
    }
    if (t == _i9ehde7y.SparkSession) {
      return _i9ehde7y.SparkSession.fromJson(data) as T;
    }
    if (t == _ipreptnt.SparkSnapshot) {
      return _ipreptnt.SparkSnapshot.fromJson(data) as T;
    }
    if (t == _ig2zwpw8.SparkTransfer) {
      return _ig2zwpw8.SparkTransfer.fromJson(data) as T;
    }
    if (t == _ij8z0ut9.TugEvent) {
      return _ij8z0ut9.TugEvent.fromJson(data) as T;
    }
    if (t == _iqmqorjk.TugInput) {
      return _iqmqorjk.TugInput.fromJson(data) as T;
    }
    if (t == _iq7mh24l.TugSession) {
      return _iq7mh24l.TugSession.fromJson(data) as T;
    }
    if (t == _ilryhx5a.TugSnapshot) {
      return _ilryhx5a.TugSnapshot.fromJson(data) as T;
    }
    if (t == _i2yiav7j.TugTeamMember) {
      return _i2yiav7j.TugTeamMember.fromJson(data) as T;
    }
    if (t == _isc.getType<_if4pnn7x.CanvasAssignment?>()) {
      return (data != null ? _if4pnn7x.CanvasAssignment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i693ebet.CanvasEvent?>()) {
      return (data != null ? _i693ebet.CanvasEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixmmysif.CanvasSession?>()) {
      return (data != null ? _ixmmysif.CanvasSession.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipkpzyxs.CanvasSnapshot?>()) {
      return (data != null ? _ipkpzyxs.CanvasSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilk5xkbu.CanvasStroke?>()) {
      return (data != null ? _ilk5xkbu.CanvasStroke.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihjol2ds.ActivityStatus?>()) {
      return (data != null ? _ihjol2ds.ActivityStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i860x2rq.ActivityType?>()) {
      return (data != null ? _i860x2rq.ActivityType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i91jmr0d.ParticipantRole?>()) {
      return (data != null ? _i91jmr0d.ParticipantRole.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4ly83lm.RoomStatus?>()) {
      return (data != null ? _i4ly83lm.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2vdgbne.ThangoException?>()) {
      return (data != null ? _i2vdgbne.ThangoException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9t34fa0.ConcertEvent?>()) {
      return (data != null ? _i9t34fa0.ConcertEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it5cegs7.ConcertSession?>()) {
      return (data != null ? _it5cegs7.ConcertSession.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igtfooji.ConcertSnapshot?>()) {
      return (data != null ? _igtfooji.ConcertSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie3k5vto.ConcertStreamEvent?>()) {
      return (data != null ? _ie3k5vto.ConcertStreamEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igby27od.QuestClue?>()) {
      return (data != null ? _igby27od.QuestClue.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ie7m81z7.QuestEvent?>()) {
      return (data != null ? _ie7m81z7.QuestEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ign19bo1.QuestGuess?>()) {
      return (data != null ? _ign19bo1.QuestGuess.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivkwuu6y.QuestSession?>()) {
      return (data != null ? _ivkwuu6y.QuestSession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ie0sz5e7.QuestSnapshot?>()) {
      return (data != null ? _ie0sz5e7.QuestSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iz7iy81t.Participant?>()) {
      return (data != null ? _iz7iy81t.Participant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix383f3m.Room?>()) {
      return (data != null ? _ix383f3m.Room.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2zch034.RoomEvent?>()) {
      return (data != null ? _i2zch034.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia6o51qs.RoomJoinResult?>()) {
      return (data != null ? _ia6o51qs.RoomJoinResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqjf478o.RoomSnapshot?>()) {
      return (data != null ? _iqjf478o.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it5r4nij.SparkEvent?>()) {
      return (data != null ? _it5r4nij.SparkEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9ehde7y.SparkSession?>()) {
      return (data != null ? _i9ehde7y.SparkSession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipreptnt.SparkSnapshot?>()) {
      return (data != null ? _ipreptnt.SparkSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig2zwpw8.SparkTransfer?>()) {
      return (data != null ? _ig2zwpw8.SparkTransfer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij8z0ut9.TugEvent?>()) {
      return (data != null ? _ij8z0ut9.TugEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqmqorjk.TugInput?>()) {
      return (data != null ? _iqmqorjk.TugInput.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq7mh24l.TugSession?>()) {
      return (data != null ? _iq7mh24l.TugSession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilryhx5a.TugSnapshot?>()) {
      return (data != null ? _ilryhx5a.TugSnapshot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2yiav7j.TugTeamMember?>()) {
      return (data != null ? _i2yiav7j.TugTeamMember.fromJson(data) : null)
          as T;
    }
    if (t == List<_if4pnn7x.CanvasAssignment>) {
      return (data as List)
              .map((e) => deserialize<_if4pnn7x.CanvasAssignment>(e))
              .toList()
          as T;
    }
    if (t == List<_ilk5xkbu.CanvasStroke>) {
      return (data as List)
              .map((e) => deserialize<_ilk5xkbu.CanvasStroke>(e))
              .toList()
          as T;
    }
    if (t == List<_i9t34fa0.ConcertEvent>) {
      return (data as List)
              .map((e) => deserialize<_i9t34fa0.ConcertEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ign19bo1.QuestGuess>) {
      return (data as List)
              .map((e) => deserialize<_ign19bo1.QuestGuess>(e))
              .toList()
          as T;
    }
    if (t == List<_igby27od.QuestClue>) {
      return (data as List)
              .map((e) => deserialize<_igby27od.QuestClue>(e))
              .toList()
          as T;
    }
    if (t == List<_iz7iy81t.Participant>) {
      return (data as List)
              .map((e) => deserialize<_iz7iy81t.Participant>(e))
              .toList()
          as T;
    }
    if (t == List<_ig2zwpw8.SparkTransfer>) {
      return (data as List)
              .map((e) => deserialize<_ig2zwpw8.SparkTransfer>(e))
              .toList()
          as T;
    }
    if (t == List<_i2yiav7j.TugTeamMember>) {
      return (data as List)
              .map((e) => deserialize<_i2yiav7j.TugTeamMember>(e))
              .toList()
          as T;
    }
    if (t == List<_ias1gi3s.CanvasStroke>) {
      return (data as List)
              .map((e) => deserialize<_ias1gi3s.CanvasStroke>(e))
              .toList()
          as T;
    }
    if (t == List<_iqltal3w.Participant>) {
      return (data as List)
              .map((e) => deserialize<_iqltal3w.Participant>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_icd3xnil.QuestClue>) {
      return (data as List)
              .map((e) => deserialize<_icd3xnil.QuestClue>(e))
              .toList()
          as T;
    }
    if (t == List<_i5sr2xjk.SparkTransfer>) {
      return (data as List)
              .map((e) => deserialize<_i5sr2xjk.SparkTransfer>(e))
              .toList()
          as T;
    }
    if (t == List<_irfhopf8.TugTeamMember>) {
      return (data as List)
              .map((e) => deserialize<_irfhopf8.TugTeamMember>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _if4pnn7x.CanvasAssignment => 'CanvasAssignment',
      _i693ebet.CanvasEvent => 'CanvasEvent',
      _ixmmysif.CanvasSession => 'CanvasSession',
      _ipkpzyxs.CanvasSnapshot => 'CanvasSnapshot',
      _ilk5xkbu.CanvasStroke => 'CanvasStroke',
      _ihjol2ds.ActivityStatus => 'ActivityStatus',
      _i860x2rq.ActivityType => 'ActivityType',
      _i91jmr0d.ParticipantRole => 'ParticipantRole',
      _i4ly83lm.RoomStatus => 'RoomStatus',
      _i2vdgbne.ThangoException => 'ThangoException',
      _i9t34fa0.ConcertEvent => 'ConcertEvent',
      _it5cegs7.ConcertSession => 'ConcertSession',
      _igtfooji.ConcertSnapshot => 'ConcertSnapshot',
      _ie3k5vto.ConcertStreamEvent => 'ConcertStreamEvent',
      _izw8z7ou.Greeting => 'Greeting',
      _igby27od.QuestClue => 'QuestClue',
      _ie7m81z7.QuestEvent => 'QuestEvent',
      _ign19bo1.QuestGuess => 'QuestGuess',
      _ivkwuu6y.QuestSession => 'QuestSession',
      _ie0sz5e7.QuestSnapshot => 'QuestSnapshot',
      _iz7iy81t.Participant => 'Participant',
      _ix383f3m.Room => 'Room',
      _i2zch034.RoomEvent => 'RoomEvent',
      _ia6o51qs.RoomJoinResult => 'RoomJoinResult',
      _iqjf478o.RoomSnapshot => 'RoomSnapshot',
      _it5r4nij.SparkEvent => 'SparkEvent',
      _i9ehde7y.SparkSession => 'SparkSession',
      _ipreptnt.SparkSnapshot => 'SparkSnapshot',
      _ig2zwpw8.SparkTransfer => 'SparkTransfer',
      _ij8z0ut9.TugEvent => 'TugEvent',
      _iqmqorjk.TugInput => 'TugInput',
      _iq7mh24l.TugSession => 'TugSession',
      _ilryhx5a.TugSnapshot => 'TugSnapshot',
      _i2yiav7j.TugTeamMember => 'TugTeamMember',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('thango_nest.', '');
    }

    switch (data) {
      case _if4pnn7x.CanvasAssignment():
        return 'CanvasAssignment';
      case _i693ebet.CanvasEvent():
        return 'CanvasEvent';
      case _ixmmysif.CanvasSession():
        return 'CanvasSession';
      case _ipkpzyxs.CanvasSnapshot():
        return 'CanvasSnapshot';
      case _ilk5xkbu.CanvasStroke():
        return 'CanvasStroke';
      case _ihjol2ds.ActivityStatus():
        return 'ActivityStatus';
      case _i860x2rq.ActivityType():
        return 'ActivityType';
      case _i91jmr0d.ParticipantRole():
        return 'ParticipantRole';
      case _i4ly83lm.RoomStatus():
        return 'RoomStatus';
      case _i2vdgbne.ThangoException():
        return 'ThangoException';
      case _i9t34fa0.ConcertEvent():
        return 'ConcertEvent';
      case _it5cegs7.ConcertSession():
        return 'ConcertSession';
      case _igtfooji.ConcertSnapshot():
        return 'ConcertSnapshot';
      case _ie3k5vto.ConcertStreamEvent():
        return 'ConcertStreamEvent';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _igby27od.QuestClue():
        return 'QuestClue';
      case _ie7m81z7.QuestEvent():
        return 'QuestEvent';
      case _ign19bo1.QuestGuess():
        return 'QuestGuess';
      case _ivkwuu6y.QuestSession():
        return 'QuestSession';
      case _ie0sz5e7.QuestSnapshot():
        return 'QuestSnapshot';
      case _iz7iy81t.Participant():
        return 'Participant';
      case _ix383f3m.Room():
        return 'Room';
      case _i2zch034.RoomEvent():
        return 'RoomEvent';
      case _ia6o51qs.RoomJoinResult():
        return 'RoomJoinResult';
      case _iqjf478o.RoomSnapshot():
        return 'RoomSnapshot';
      case _it5r4nij.SparkEvent():
        return 'SparkEvent';
      case _i9ehde7y.SparkSession():
        return 'SparkSession';
      case _ipreptnt.SparkSnapshot():
        return 'SparkSnapshot';
      case _ig2zwpw8.SparkTransfer():
        return 'SparkTransfer';
      case _ij8z0ut9.TugEvent():
        return 'TugEvent';
      case _iqmqorjk.TugInput():
        return 'TugInput';
      case _iq7mh24l.TugSession():
        return 'TugSession';
      case _ilryhx5a.TugSnapshot():
        return 'TugSnapshot';
      case _i2yiav7j.TugTeamMember():
        return 'TugTeamMember';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CanvasAssignment') {
      return deserialize<_if4pnn7x.CanvasAssignment>(data['data']);
    }
    if (dataClassName == 'CanvasEvent') {
      return deserialize<_i693ebet.CanvasEvent>(data['data']);
    }
    if (dataClassName == 'CanvasSession') {
      return deserialize<_ixmmysif.CanvasSession>(data['data']);
    }
    if (dataClassName == 'CanvasSnapshot') {
      return deserialize<_ipkpzyxs.CanvasSnapshot>(data['data']);
    }
    if (dataClassName == 'CanvasStroke') {
      return deserialize<_ilk5xkbu.CanvasStroke>(data['data']);
    }
    if (dataClassName == 'ActivityStatus') {
      return deserialize<_ihjol2ds.ActivityStatus>(data['data']);
    }
    if (dataClassName == 'ActivityType') {
      return deserialize<_i860x2rq.ActivityType>(data['data']);
    }
    if (dataClassName == 'ParticipantRole') {
      return deserialize<_i91jmr0d.ParticipantRole>(data['data']);
    }
    if (dataClassName == 'RoomStatus') {
      return deserialize<_i4ly83lm.RoomStatus>(data['data']);
    }
    if (dataClassName == 'ThangoException') {
      return deserialize<_i2vdgbne.ThangoException>(data['data']);
    }
    if (dataClassName == 'ConcertEvent') {
      return deserialize<_i9t34fa0.ConcertEvent>(data['data']);
    }
    if (dataClassName == 'ConcertSession') {
      return deserialize<_it5cegs7.ConcertSession>(data['data']);
    }
    if (dataClassName == 'ConcertSnapshot') {
      return deserialize<_igtfooji.ConcertSnapshot>(data['data']);
    }
    if (dataClassName == 'ConcertStreamEvent') {
      return deserialize<_ie3k5vto.ConcertStreamEvent>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'QuestClue') {
      return deserialize<_igby27od.QuestClue>(data['data']);
    }
    if (dataClassName == 'QuestEvent') {
      return deserialize<_ie7m81z7.QuestEvent>(data['data']);
    }
    if (dataClassName == 'QuestGuess') {
      return deserialize<_ign19bo1.QuestGuess>(data['data']);
    }
    if (dataClassName == 'QuestSession') {
      return deserialize<_ivkwuu6y.QuestSession>(data['data']);
    }
    if (dataClassName == 'QuestSnapshot') {
      return deserialize<_ie0sz5e7.QuestSnapshot>(data['data']);
    }
    if (dataClassName == 'Participant') {
      return deserialize<_iz7iy81t.Participant>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_ix383f3m.Room>(data['data']);
    }
    if (dataClassName == 'RoomEvent') {
      return deserialize<_i2zch034.RoomEvent>(data['data']);
    }
    if (dataClassName == 'RoomJoinResult') {
      return deserialize<_ia6o51qs.RoomJoinResult>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_iqjf478o.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'SparkEvent') {
      return deserialize<_it5r4nij.SparkEvent>(data['data']);
    }
    if (dataClassName == 'SparkSession') {
      return deserialize<_i9ehde7y.SparkSession>(data['data']);
    }
    if (dataClassName == 'SparkSnapshot') {
      return deserialize<_ipreptnt.SparkSnapshot>(data['data']);
    }
    if (dataClassName == 'SparkTransfer') {
      return deserialize<_ig2zwpw8.SparkTransfer>(data['data']);
    }
    if (dataClassName == 'TugEvent') {
      return deserialize<_ij8z0ut9.TugEvent>(data['data']);
    }
    if (dataClassName == 'TugInput') {
      return deserialize<_iqmqorjk.TugInput>(data['data']);
    }
    if (dataClassName == 'TugSession') {
      return deserialize<_iq7mh24l.TugSession>(data['data']);
    }
    if (dataClassName == 'TugSnapshot') {
      return deserialize<_ilryhx5a.TugSnapshot>(data['data']);
    }
    if (dataClassName == 'TugTeamMember') {
      return deserialize<_i2yiav7j.TugTeamMember>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('thango_nest', this);
    _iacc.Protocol().registerHostProtocol('thango_nest', this);
  }

  @override
  String getModuleName() => 'thango_nest';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
