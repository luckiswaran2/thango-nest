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
import '../canvas/canvas_assignment.dart' as _ixputdot;
import '../canvas/canvas_session.dart' as _igl7na3q;
import '../canvas/canvas_stroke.dart' as _i9mcsp4j;

abstract class CanvasSnapshot
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CanvasSnapshot._({
    required this.session,
    required this.assignments,
    required this.strokes,
    required this.version,
  });

  factory CanvasSnapshot({
    required _igl7na3q.CanvasSession session,
    required List<_ixputdot.CanvasAssignment> assignments,
    required List<_i9mcsp4j.CanvasStroke> strokes,
    required int version,
  }) = _CanvasSnapshotImpl;

  factory CanvasSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return CanvasSnapshot(
      session: _ib1vjq76.Protocol().deserialize<_igl7na3q.CanvasSession>(
        jsonSerialization['session'],
      ),
      assignments: _ib1vjq76.Protocol()
          .deserialize<List<_ixputdot.CanvasAssignment>>(
            jsonSerialization['assignments'],
          ),
      strokes: _ib1vjq76.Protocol().deserialize<List<_i9mcsp4j.CanvasStroke>>(
        jsonSerialization['strokes'],
      ),
      version: jsonSerialization['version'] as int,
    );
  }

  _igl7na3q.CanvasSession session;

  List<_ixputdot.CanvasAssignment> assignments;

  List<_i9mcsp4j.CanvasStroke> strokes;

  int version;

  /// Returns a shallow copy of this [CanvasSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CanvasSnapshot copyWith({
    _igl7na3q.CanvasSession? session,
    List<_ixputdot.CanvasAssignment>? assignments,
    List<_i9mcsp4j.CanvasStroke>? strokes,
    int? version,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CanvasSnapshot',
      'session': session.toJson(),
      'assignments': assignments.toJson(valueToJson: (v) => v.toJson()),
      'strokes': strokes.toJson(valueToJson: (v) => v.toJson()),
      'version': version,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CanvasSnapshot',
      'session': session.toJsonForProtocol(),
      'assignments': assignments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'strokes': strokes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'version': version,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CanvasSnapshotImpl extends CanvasSnapshot {
  _CanvasSnapshotImpl({
    required _igl7na3q.CanvasSession session,
    required List<_ixputdot.CanvasAssignment> assignments,
    required List<_i9mcsp4j.CanvasStroke> strokes,
    required int version,
  }) : super._(
         session: session,
         assignments: assignments,
         strokes: strokes,
         version: version,
       );

  /// Returns a shallow copy of this [CanvasSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CanvasSnapshot copyWith({
    _igl7na3q.CanvasSession? session,
    List<_ixputdot.CanvasAssignment>? assignments,
    List<_i9mcsp4j.CanvasStroke>? strokes,
    int? version,
  }) {
    return CanvasSnapshot(
      session: session ?? this.session.copyWith(),
      assignments:
          assignments ?? this.assignments.map((e0) => e0.copyWith()).toList(),
      strokes: strokes ?? this.strokes.map((e0) => e0.copyWith()).toList(),
      version: version ?? this.version,
    );
  }
}
