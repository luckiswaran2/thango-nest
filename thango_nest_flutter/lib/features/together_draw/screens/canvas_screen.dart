import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/live_status_indicator.dart';
import '../../rooms/providers/room_provider.dart';
import '../providers/canvas_provider.dart';

/// Collaborative Blind-Canvas drawing & final reveal screen.
class CanvasScreen extends ConsumerStatefulWidget {
  const CanvasScreen({super.key});

  @override
  ConsumerState<CanvasScreen> createState() => _CanvasScreenState();
}

class _CanvasScreenState extends ConsumerState<CanvasScreen> {
  static const _palette = [
    Color(0xFFFF6B4A),
    Color(0xFFFFB84D),
    Color(0xFF2CC2B4),
    Color(0xFFD16B9D),
    Color(0xFF7B84FF),
    Color(0xFFFBF6EE),
  ];

  Color _selectedColor = _palette.first;
  double _strokeWidth = 6.0;
  List<Offset> _activePoints = [];

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(canvasControllerProvider.notifier).connect(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final roomState = ref.watch(roomControllerProvider);
    final canvasState = ref.watch(canvasControllerProvider);
    final snap = canvasState.snapshot;
    final mine = canvasState.myAssignment;
    final textTheme = Theme.of(context).textTheme;

    if (snap == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Blind-Canvas')),
        body: Center(
          child: canvasState.error != null
              ? Text(canvasState.error!)
              : const CircularProgressIndicator(),
        ),
      );
    }

    final session = snap.session;
    final revealed = session.revealEnabled;
    final canDraw = !revealed && !roomState.isSpectator && mine != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(session.promptTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: LiveStatusIndicator(
              label: revealed
                  ? 'Revealed'
                  : 'Section ${(mine?.sectionIndex ?? 0) + 1}',
              color: revealed ? AppColors.lagoon : AppColors.berry,
              compact: true,
            ),
          ),
          if (roomState.isHost)
            TextButton(
              onPressed: () async {
                await ref.read(canvasControllerProvider.notifier).endSession();
                if (context.mounted) Navigator.of(context).pop();
              },
              child: const Text('End'),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              children: [
                if (canvasState.error != null) ...[
                  Text(
                    canvasState.error!,
                    style: const TextStyle(color: AppColors.disconnected),
                  ),
                  const SizedBox(height: 10),
                ],
                Text(
                  revealed
                      ? 'Final Artwork Revealed!'
                      : 'Draw ONLY your secret section. Other sections unlock at the reveal.',
                  style: textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AspectRatio(
                  aspectRatio: 1.0,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final side = constraints.maxWidth;
                      return Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A161F),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: revealed
                                ? AppColors.lagoon
                                : AppColors.berry,
                            width: 2,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: revealed
                            ? CustomPaint(
                                painter: _RevealedCanvasPainter(
                                  session: session,
                                  assignments: snap.assignments,
                                  strokes: snap.strokes,
                                ),
                              )
                            : GestureDetector(
                                onPanStart: !canDraw
                                    ? null
                                    : (details) {
                                        final local = details.localPosition;
                                        setState(() {
                                          _activePoints = [
                                            Offset(
                                              (local.dx / side).clamp(0.0, 1.0),
                                              (local.dy / side).clamp(0.0, 1.0),
                                            ),
                                          ];
                                        });
                                      },
                                onPanUpdate: !canDraw
                                    ? null
                                    : (details) {
                                        final local = details.localPosition;
                                        setState(() {
                                          _activePoints = [
                                            ..._activePoints,
                                            Offset(
                                              (local.dx / side).clamp(0.0, 1.0),
                                              (local.dy / side).clamp(0.0, 1.0),
                                            ),
                                          ];
                                        });
                                      },
                                onPanEnd: !canDraw
                                    ? null
                                    : (_) async {
                                        final pts = _activePoints
                                            .map((p) => [p.dx, p.dy])
                                            .toList();
                                        setState(() => _activePoints = []);
                                        await ref
                                            .read(
                                              canvasControllerProvider.notifier,
                                            )
                                            .submitStroke(
                                              normalizedPoints: pts,
                                              colorValue: _selectedColor
                                                  .toARGB32(),
                                              strokeWidth: _strokeWidth,
                                            );
                                      },
                                child: CustomPaint(
                                  painter: _SectionCanvasPainter(
                                    strokes: snap.strokes
                                        .where(
                                          (s) =>
                                              s.sectionIndex ==
                                              (mine?.sectionIndex ?? -1),
                                        )
                                        .toList(),
                                    activePoints: _activePoints,
                                    activeColor: _selectedColor,
                                    activeWidth: _strokeWidth,
                                  ),
                                ),
                              ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                if (canDraw) ...[
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final color in _palette)
                        GestureDetector(
                          onTap: () => setState(() => _selectedColor = color),
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: color,
                              border: Border.all(
                                color: _selectedColor == color
                                    ? Colors.white
                                    : Colors.transparent,
                                width: 3,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text('Brush'),
                      Expanded(
                        child: Slider(
                          value: _strokeWidth,
                          min: 2,
                          max: 20,
                          onChanged: (v) => setState(() => _strokeWidth = v),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: mine.isCompleted
                            ? null
                            : () => ref
                                  .read(canvasControllerProvider.notifier)
                                  .markComplete(),
                        icon: const Icon(Icons.check_rounded, size: 18),
                        label: Text(mine.isCompleted ? 'Done' : 'Mark Ready'),
                      ),
                    ],
                  ),
                ],
                if (roomState.isHost && !revealed) ...[
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => ref
                        .read(canvasControllerProvider.notifier)
                        .revealCanvas(),
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: const Text('Reveal Masterpiece to Everyone'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCanvasPainter extends CustomPainter {
  _SectionCanvasPainter({
    required this.strokes,
    required this.activePoints,
    required this.activeColor,
    required this.activeWidth,
  });

  final List<CanvasStroke> strokes;
  final List<Offset> activePoints;
  final Color activeColor;
  final double activeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      _drawJsonStroke(
        canvas,
        size,
        stroke,
        Rect.fromLTWH(0, 0, size.width, size.height),
      );
    }
    if (activePoints.length > 1) {
      final paint = Paint()
        ..color = activeColor
        ..strokeWidth = activeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      final path = Path()
        ..moveTo(
          activePoints.first.dx * size.width,
          activePoints.first.dy * size.height,
        );
      for (final p in activePoints.skip(1)) {
        path.lineTo(p.dx * size.width, p.dy * size.height);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SectionCanvasPainter oldDelegate) => true;
}

class _RevealedCanvasPainter extends CustomPainter {
  _RevealedCanvasPainter({
    required this.session,
    required this.assignments,
    required this.strokes,
  });

  final CanvasSession session;
  final List<CanvasAssignment> assignments;
  final List<CanvasStroke> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final cellW = size.width / session.gridCols;
    final cellH = size.height / session.gridRows;

    for (var r = 0; r < session.gridRows; r++) {
      for (var c = 0; c < session.gridCols; c++) {
        canvas.drawRect(
          Rect.fromLTWH(c * cellW, r * cellH, cellW, cellH),
          gridPaint,
        );
      }
    }

    for (final stroke in strokes) {
      final idx = stroke.sectionIndex;
      final col = idx % session.gridCols;
      final row = idx ~/ session.gridCols;
      final rect = Rect.fromLTWH(col * cellW, row * cellH, cellW, cellH);
      _drawJsonStroke(canvas, size, stroke, rect);
    }
  }

  @override
  bool shouldRepaint(covariant _RevealedCanvasPainter oldDelegate) => true;
}

void _drawJsonStroke(
  Canvas canvas,
  Size size,
  CanvasStroke stroke,
  Rect targetRect,
) {
  final dynamic decoded = jsonDecode(stroke.pointsJson);
  if (decoded is! List || decoded.isEmpty) return;

  final paint = Paint()
    ..color = Color(stroke.strokeColor)
    ..strokeWidth =
        stroke.strokeWidth * (targetRect.width / size.width).clamp(0.4, 1.0)
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..style = PaintingStyle.stroke;

  final path = Path();
  for (var i = 0; i < decoded.length; i++) {
    final pt = decoded[i] as List<dynamic>;
    final x = targetRect.left + (pt[0] as num).toDouble() * targetRect.width;
    final y = targetRect.top + (pt[1] as num).toDouble() * targetRect.height;
    if (i == 0) {
      path.moveTo(x, y);
    } else {
      path.lineTo(x, y);
    }
  }
  canvas.drawPath(path, paint);
}
