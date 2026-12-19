import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/exercise_library.dart';
import '../models/workout_session.dart';
import '../providers/workout_provider.dart';
import '../services/database_service.dart';
import '../theme/app_colors.dart';

/// Full-screen share flow for a completed workout — reachable from workout
/// history at any time, not only right after finishing. Renders a branded
/// share card (workout name/date, exercises with sets/reps/weight, total
/// time, and an optional personal note) and shares it as an image via the
/// native share sheet.
class ShareWorkoutScreen extends StatefulWidget {
  final WorkoutSession session;
  final String workoutTitle;

  const ShareWorkoutScreen({
    super.key,
    required this.session,
    required this.workoutTitle,
  });

  @override
  State<ShareWorkoutScreen> createState() => _ShareWorkoutScreenState();
}

class _ShareWorkoutScreenState extends State<ShareWorkoutScreen> {
  final _cardKey = GlobalKey();
  late final TextEditingController _noteCtrl;
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    _noteCtrl = TextEditingController(text: widget.session.note ?? '');
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _formatDuration(int seconds) {
    if (seconds <= 0) return '—';
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      final newNote = _noteCtrl.text.trim();
      if (newNote != (widget.session.note ?? '')) {
        widget.session.note = newNote.isEmpty ? null : newNote;
        await DatabaseService.instance
            .updateSessionNote(widget.session.id, widget.session.note);
      }

      // Let the note change repaint the card before capturing.
      await Future.delayed(const Duration(milliseconds: 50));

      final boundary = _cardKey.currentContext!.findRenderObject()
          as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      final bytes = byteData!.buffer.asUint8List();

      final file = XFile.fromData(
        bytes,
        name: 'workout-share.png',
        mimeType: 'image/png',
      );
      await Share.shareXFiles(
        [file],
        text: '${widget.workoutTitle} — completed via iDemandFitness',
      );
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final unit = context.watch<WorkoutProvider>().weightUnit;
    final unitLabel = unit == WeightUnit.kg ? 'kg' : 'lbs';
    double displayWeight(double lbs) =>
        unit == WeightUnit.kg ? lbs / 2.20462 : lbs;

    final Map<String, List<SetLog>> byExercise = {};
    for (final s in widget.session.sets) {
      byExercise.putIfAbsent(s.exerciseId, () => []).add(s);
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text('Share Workout', style: Theme.of(context).textTheme.titleLarge),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: RepaintBoundary(
                    key: _cardKey,
                    child: _ShareCard(
                      workoutTitle: widget.workoutTitle,
                      dateLabel: _formatDate(widget.session.date),
                      durationLabel:
                          _formatDuration(widget.session.durationSeconds),
                      byExercise: byExercise,
                      note: _noteCtrl.text.trim().isEmpty
                          ? null
                          : _noteCtrl.text.trim(),
                      unitLabel: unitLabel,
                      displayWeight: displayWeight,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _noteCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Add a personal note (optional)',
                      hintText: 'e.g. "New PR on squats today"',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _sharing ? null : _share,
                      icon: _sharing
                          ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: c.onAccent,
                              ),
                            )
                          : const Icon(Icons.share_outlined, size: 18),
                      label: Text(_sharing ? 'Preparing…' : 'Share'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShareCard extends StatelessWidget {
  final String workoutTitle;
  final String dateLabel;
  final String durationLabel;
  final Map<String, List<SetLog>> byExercise;
  final String? note;
  final String unitLabel;
  final double Function(double) displayWeight;

  const _ShareCard({
    required this.workoutTitle,
    required this.dateLabel,
    required this.durationLabel,
    required this.byExercise,
    required this.note,
    required this.unitLabel,
    required this.displayWeight,
  });

  @override
  Widget build(BuildContext context) {
    const cardBg = Color(0xFF0B0F14);
    const cardInk = Colors.white;
    const cardMuted = Color(0xFFB0B7C3);
    const cardAccent = Color(0xFF1E90FF);

    return Container(
      width: 340,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B0F14), Color(0xFF161B22)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: cardAccent,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('iDF',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 8),
              const Text('iDemandFitness',
                  style: TextStyle(
                      color: cardMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 24),
          Text(workoutTitle,
              style: const TextStyle(
                  color: cardInk,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(dateLabel, style: const TextStyle(color: cardMuted, fontSize: 13)),
          const SizedBox(height: 20),
          const Divider(color: Color(0xFF232A35), height: 1),
          const SizedBox(height: 16),
          for (final entry in byExercise.entries) ...[
            Text(
              exerciseLibrary
                  .firstWhere((e) => e.id == entry.key,
                      orElse: () => exerciseLibrary.first)
                  .name,
              style: const TextStyle(
                  color: cardInk, fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            for (final s in entry.value)
              Padding(
                padding: const EdgeInsets.only(bottom: 4, left: 4),
                child: Text(
                  'Set ${s.setNumber} · ${displayWeight(s.weight).toStringAsFixed(displayWeight(s.weight) % 1 == 0 ? 0 : 1)} $unitLabel × ${s.reps} reps',
                  style: const TextStyle(color: cardMuted, fontSize: 13),
                ),
              ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 6),
          const Divider(color: Color(0xFF232A35), height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOTAL TIME',
                  style: TextStyle(
                      color: cardMuted,
                      fontSize: 11,
                      letterSpacing: 1.0,
                      fontWeight: FontWeight.w600)),
              Text(durationLabel,
                  style: const TextStyle(
                      color: cardAccent,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          if (note != null) ...[
            const SizedBox(height: 16),
            Text('"$note"',
                style: const TextStyle(
                    color: cardInk,
                    fontSize: 14,
                    fontStyle: FontStyle.italic)),
          ],
        ],
      ),
    );
  }
}
