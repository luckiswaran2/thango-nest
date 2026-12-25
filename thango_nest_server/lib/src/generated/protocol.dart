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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:thango_nest_server/src/generated/canvas/canvas_stroke.dart'
    as _iwy0rnj0;
import 'package:thango_nest_server/src/generated/quest/quest_clue.dart'
    as _i1nbx235;
import 'package:thango_nest_server/src/generated/rooms/participant.dart'
    as _if3jme3x;
import 'package:thango_nest_server/src/generated/spark/spark_transfer.dart'
    as _is4c75fa;
import 'package:thango_nest_server/src/generated/tug/tug_team_member.dart'
    as _iqpyhe61;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_if4pnn7x.CanvasAssignment>,
          _is.getType<_i693ebet.CanvasEvent>,
          _is.getType<_ixmmysif.CanvasSession>,
          _is.getType<_ipkpzyxs.CanvasSnapshot>,
          _is.getType<_ilk5xkbu.CanvasStroke>,
          _is.getType<_ihjol2ds.ActivityStatus>,
          _is.getType<_i860x2rq.ActivityType>,
          _is.getType<_i91jmr0d.ParticipantRole>,
          _is.getType<_i4ly83lm.RoomStatus>,
          _is.getType<_i2vdgbne.ThangoException>,
          _is.getType<_i9t34fa0.ConcertEvent>,
          _is.getType<_it5cegs7.ConcertSession>,
          _is.getType<_igtfooji.ConcertSnapshot>,
          _is.getType<_ie3k5vto.ConcertStreamEvent>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_igby27od.QuestClue>,
          _is.getType<_ie7m81z7.QuestEvent>,
          _is.getType<_ign19bo1.QuestGuess>,
          _is.getType<_ivkwuu6y.QuestSession>,
          _is.getType<_ie0sz5e7.QuestSnapshot>,
          _is.getType<_iz7iy81t.Participant>,
          _is.getType<_ix383f3m.Room>,
          _is.getType<_i2zch034.RoomEvent>,
          _is.getType<_ia6o51qs.RoomJoinResult>,
          _is.getType<_iqjf478o.RoomSnapshot>,
          _is.getType<_it5r4nij.SparkEvent>,
          _is.getType<_i9ehde7y.SparkSession>,
          _is.getType<_ipreptnt.SparkSnapshot>,
          _is.getType<_ig2zwpw8.SparkTransfer>,
          _is.getType<_ij8z0ut9.TugEvent>,
          _is.getType<_iqmqorjk.TugInput>,
          _is.getType<_iq7mh24l.TugSession>,
          _is.getType<_ilryhx5a.TugSnapshot>,
          _is.getType<_i2yiav7j.TugTeamMember>,
          _is.getType<_if4pnn7x.CanvasAssignment?>,
          _is.getType<_i693ebet.CanvasEvent?>,
          _is.getType<_ixmmysif.CanvasSession?>,
          _is.getType<_ipkpzyxs.CanvasSnapshot?>,
          _is.getType<_ilk5xkbu.CanvasStroke?>,
          _is.getType<_ihjol2ds.ActivityStatus?>,
          _is.getType<_i860x2rq.ActivityType?>,
          _is.getType<_i91jmr0d.ParticipantRole?>,
          _is.getType<_i4ly83lm.RoomStatus?>,
          _is.getType<_i2vdgbne.ThangoException?>,
          _is.getType<_i9t34fa0.ConcertEvent?>,
          _is.getType<_it5cegs7.ConcertSession?>,
          _is.getType<_igtfooji.ConcertSnapshot?>,
          _is.getType<_ie3k5vto.ConcertStreamEvent?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_igby27od.QuestClue?>,
          _is.getType<_ie7m81z7.QuestEvent?>,
          _is.getType<_ign19bo1.QuestGuess?>,
          _is.getType<_ivkwuu6y.QuestSession?>,
          _is.getType<_ie0sz5e7.QuestSnapshot?>,
          _is.getType<_iz7iy81t.Participant?>,
          _is.getType<_ix383f3m.Room?>,
          _is.getType<_i2zch034.RoomEvent?>,
          _is.getType<_ia6o51qs.RoomJoinResult?>,
          _is.getType<_iqjf478o.RoomSnapshot?>,
          _is.getType<_it5r4nij.SparkEvent?>,
          _is.getType<_i9ehde7y.SparkSession?>,
          _is.getType<_ipreptnt.SparkSnapshot?>,
          _is.getType<_ig2zwpw8.SparkTransfer?>,
          _is.getType<_ij8z0ut9.TugEvent?>,
          _is.getType<_iqmqorjk.TugInput?>,
          _is.getType<_iq7mh24l.TugSession?>,
          _is.getType<_ilryhx5a.TugSnapshot?>,
          _is.getType<_i2yiav7j.TugTeamMember?>,
          _is.getType<List<_if4pnn7x.CanvasAssignment>>,
          _is.getType<List<_ilk5xkbu.CanvasStroke>>,
          _is.getType<List<_i9t34fa0.ConcertEvent>>,
          _is.getType<List<_ign19bo1.QuestGuess>>,
          _is.getType<List<_igby27od.QuestClue>>,
          _is.getType<List<_iz7iy81t.Participant>>,
          _is.getType<List<_ig2zwpw8.SparkTransfer>>,
          _is.getType<List<_i2yiav7j.TugTeamMember>>,
          _is.getType<List<_iwy0rnj0.CanvasStroke>>,
          _is.getType<List<_if3jme3x.Participant>>,
          _is.getType<List<String>>,
          _is.getType<List<String>?>,
          _is.getType<List<_i1nbx235.QuestClue>>,
          _is.getType<List<_is4c75fa.SparkTransfer>>,
          _is.getType<List<_iqpyhe61.TugTeamMember>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'canvas_assignment',
      dartName: 'CanvasAssignment',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sectionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sectionX',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'sectionY',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'sectionWidth',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'sectionHeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'isCompleted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'canvas_assignment_fk_0',
          columns: ['sessionId'],
          referenceTable: 'canvas_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'canvas_assignment__sessionId__participantId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'canvas_assignment_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'canvas_session',
      dartName: 'CanvasSession',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActivityStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'promptTitle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Shared Masterpiece\'',
        ),
        _isp.ColumnDefinition(
          name: 'canvasWidth',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1000.0',
        ),
        _isp.ColumnDefinition(
          name: 'canvasHeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1000.0',
        ),
        _isp.ColumnDefinition(
          name: 'gridCols',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '2',
        ),
        _isp.ColumnDefinition(
          name: 'gridRows',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '2',
        ),
        _isp.ColumnDefinition(
          name: 'revealEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'canvas_session_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'canvas_session_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'canvas_stroke',
      dartName: 'CanvasStroke',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sectionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pointsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'strokeColor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'strokeWidth',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'canvas_stroke_fk_0',
          columns: ['sessionId'],
          referenceTable: 'canvas_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'canvas_stroke_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'concert_event',
      dartName: 'ConcertEvent',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventPayload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'concert_event_fk_0',
          columns: ['sessionId'],
          referenceTable: 'concert_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'concert_event_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'concert_session',
      dartName: 'ConcertSession',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActivityStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'activePattern',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'wave\'',
        ),
        _isp.ColumnDefinition(
          name: 'activeColor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '4294929226',
        ),
        _isp.ColumnDefinition(
          name: 'secondaryColor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '4294948941',
        ),
        _isp.ColumnDefinition(
          name: 'intensity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.8',
        ),
        _isp.ColumnDefinition(
          name: 'beatIntervalMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '600',
        ),
        _isp.ColumnDefinition(
          name: 'startAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'currentSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'concert_session_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'concert_session_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'participant',
      dartName: 'Participant',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ParticipantRole',
        ),
        _isp.ColumnDefinition(
          name: 'sessionTokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isConnected',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isRemoved',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'participant_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'participant__sessionTokenHash__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionTokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'participant_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'quest_clue',
      dartName: 'QuestClue',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'assignedParticipantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'clueContent',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'clueOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isRevealed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'quest_clue_fk_0',
          columns: ['sessionId'],
          referenceTable: 'quest_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'quest_clue_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'quest_guess',
      dartName: 'QuestGuess',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAnswer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isCorrect',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'quest_guess_fk_0',
          columns: ['sessionId'],
          referenceTable: 'quest_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'quest_guess_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'quest_session',
      dartName: 'QuestSession',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActivityStatus',
          columnDefault: '\'waiting\'',
        ),
        _isp.ColumnDefinition(
          name: 'mysteryTitle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mysteryDescription',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'answerHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'answerReveal',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'guessesRemaining',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'isSolved',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'winningParticipantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'quest_session_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'quest_session_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room',
      dartName: 'Room',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'roomName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostParticipantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomStatus',
          columnDefault: '\'waiting\'',
        ),
        _isp.ColumnDefinition(
          name: 'currentActivity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActivityType',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room__roomCode__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'room_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'spark_session',
      dartName: 'SparkSession',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActivityStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'currentOwnerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'pendingTransferId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'transferCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'spark_session_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'spark_session_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'spark_transfer',
      dartName: 'SparkTransfer',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromParticipantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'toParticipantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'transferStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'edgeDirection',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'right\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'spark_transfer_fk_0',
          columns: ['sessionId'],
          referenceTable: 'spark_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'spark_transfer_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'tug_input',
      dartName: 'TugInput',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'team',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputStrength',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'tug_input_fk_0',
          columns: ['sessionId'],
          referenceTable: 'tug_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'tug_input_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'tug_session',
      dartName: 'TugSession',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActivityStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'teamAScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'teamBScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'ropePosition',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'ropeVelocity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'winningTeam',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'tug_session_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'tug_session_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'tug_team_member',
      dartName: 'TugTeamMember',
      schema: 'public',
      module: 'thango_nest',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'team',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'totalPulls',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'lastInputAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'tug_team_member_fk_0',
          columns: ['sessionId'],
          referenceTable: 'tug_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'tug_team_member__sessionId__participantId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'tug_team_member_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_if4pnn7x.CanvasAssignment?>()) {
      return (data != null ? _if4pnn7x.CanvasAssignment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i693ebet.CanvasEvent?>()) {
      return (data != null ? _i693ebet.CanvasEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixmmysif.CanvasSession?>()) {
      return (data != null ? _ixmmysif.CanvasSession.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipkpzyxs.CanvasSnapshot?>()) {
      return (data != null ? _ipkpzyxs.CanvasSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilk5xkbu.CanvasStroke?>()) {
      return (data != null ? _ilk5xkbu.CanvasStroke.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihjol2ds.ActivityStatus?>()) {
      return (data != null ? _ihjol2ds.ActivityStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i860x2rq.ActivityType?>()) {
      return (data != null ? _i860x2rq.ActivityType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i91jmr0d.ParticipantRole?>()) {
      return (data != null ? _i91jmr0d.ParticipantRole.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4ly83lm.RoomStatus?>()) {
      return (data != null ? _i4ly83lm.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2vdgbne.ThangoException?>()) {
      return (data != null ? _i2vdgbne.ThangoException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9t34fa0.ConcertEvent?>()) {
      return (data != null ? _i9t34fa0.ConcertEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it5cegs7.ConcertSession?>()) {
      return (data != null ? _it5cegs7.ConcertSession.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igtfooji.ConcertSnapshot?>()) {
      return (data != null ? _igtfooji.ConcertSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie3k5vto.ConcertStreamEvent?>()) {
      return (data != null ? _ie3k5vto.ConcertStreamEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_igby27od.QuestClue?>()) {
      return (data != null ? _igby27od.QuestClue.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie7m81z7.QuestEvent?>()) {
      return (data != null ? _ie7m81z7.QuestEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ign19bo1.QuestGuess?>()) {
      return (data != null ? _ign19bo1.QuestGuess.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivkwuu6y.QuestSession?>()) {
      return (data != null ? _ivkwuu6y.QuestSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie0sz5e7.QuestSnapshot?>()) {
      return (data != null ? _ie0sz5e7.QuestSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iz7iy81t.Participant?>()) {
      return (data != null ? _iz7iy81t.Participant.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix383f3m.Room?>()) {
      return (data != null ? _ix383f3m.Room.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2zch034.RoomEvent?>()) {
      return (data != null ? _i2zch034.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ia6o51qs.RoomJoinResult?>()) {
      return (data != null ? _ia6o51qs.RoomJoinResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqjf478o.RoomSnapshot?>()) {
      return (data != null ? _iqjf478o.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it5r4nij.SparkEvent?>()) {
      return (data != null ? _it5r4nij.SparkEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9ehde7y.SparkSession?>()) {
      return (data != null ? _i9ehde7y.SparkSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipreptnt.SparkSnapshot?>()) {
      return (data != null ? _ipreptnt.SparkSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig2zwpw8.SparkTransfer?>()) {
      return (data != null ? _ig2zwpw8.SparkTransfer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij8z0ut9.TugEvent?>()) {
      return (data != null ? _ij8z0ut9.TugEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqmqorjk.TugInput?>()) {
      return (data != null ? _iqmqorjk.TugInput.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq7mh24l.TugSession?>()) {
      return (data != null ? _iq7mh24l.TugSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilryhx5a.TugSnapshot?>()) {
      return (data != null ? _ilryhx5a.TugSnapshot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2yiav7j.TugTeamMember?>()) {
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
    if (t == List<_iwy0rnj0.CanvasStroke>) {
      return (data as List)
              .map((e) => deserialize<_iwy0rnj0.CanvasStroke>(e))
              .toList()
          as T;
    }
    if (t == List<_if3jme3x.Participant>) {
      return (data as List)
              .map((e) => deserialize<_if3jme3x.Participant>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i1nbx235.QuestClue>) {
      return (data as List)
              .map((e) => deserialize<_i1nbx235.QuestClue>(e))
              .toList()
          as T;
    }
    if (t == List<_is4c75fa.SparkTransfer>) {
      return (data as List)
              .map((e) => deserialize<_is4c75fa.SparkTransfer>(e))
              .toList()
          as T;
    }
    if (t == List<_iqpyhe61.TugTeamMember>) {
      return (data as List)
              .map((e) => deserialize<_iqpyhe61.TugTeamMember>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('thango_nest', this);
    _iacs.Protocol().registerHostProtocol('thango_nest', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _if4pnn7x.CanvasAssignment:
        return _if4pnn7x.CanvasAssignment.t;
      case _ixmmysif.CanvasSession:
        return _ixmmysif.CanvasSession.t;
      case _ilk5xkbu.CanvasStroke:
        return _ilk5xkbu.CanvasStroke.t;
      case _i9t34fa0.ConcertEvent:
        return _i9t34fa0.ConcertEvent.t;
      case _it5cegs7.ConcertSession:
        return _it5cegs7.ConcertSession.t;
      case _igby27od.QuestClue:
        return _igby27od.QuestClue.t;
      case _ign19bo1.QuestGuess:
        return _ign19bo1.QuestGuess.t;
      case _ivkwuu6y.QuestSession:
        return _ivkwuu6y.QuestSession.t;
      case _iz7iy81t.Participant:
        return _iz7iy81t.Participant.t;
      case _ix383f3m.Room:
        return _ix383f3m.Room.t;
      case _i9ehde7y.SparkSession:
        return _i9ehde7y.SparkSession.t;
      case _ig2zwpw8.SparkTransfer:
        return _ig2zwpw8.SparkTransfer.t;
      case _iqmqorjk.TugInput:
        return _iqmqorjk.TugInput.t;
      case _iq7mh24l.TugSession:
        return _iq7mh24l.TugSession.t;
      case _i2yiav7j.TugTeamMember:
        return _i2yiav7j.TugTeamMember.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
