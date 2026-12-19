import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/workout_session.dart';
import '../providers/challenge_provider.dart';
import '../providers/workout_provider.dart';
import '../services/database_service.dart';
import '../theme/app_colors.dart';
import '../data/exercise_library.dart';
import '../data/sample_programs.dart';
import 'share_workout_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<WorkoutSession>> _sessionsFuture;

  @override
  void initState() {
    super.initState();
    _sessionsFuture = DatabaseService.instance.getCompletedSessions();
  }

  (int, int, int) _summaryOf(List<WorkoutSession> sessions) {
    final db = DatabaseService.instance;
    return (
      db.sessionsThisWeekFrom(sessions),
      db.sessionsThisMonthFrom(sessions),
      db.workoutStreakFrom(sessions),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text('Progress', style: Theme.of(context).textTheme.titleLarge),
      ),
      body: FutureBuilder<List<WorkoutSession>>(
        future: _sessionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final sessions = snapshot.data ?? [];
          final summary = _summaryOf(sessions);

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              _ProgressSummaryCard(
                weekCount: summary.$1,
                monthCount: summary.$2,
                streak: summary.$3,
              ),
              if (sessions.isNotEmpty) ...[
                const SizedBox(height: 16),
                _ConsistencyCard(sessions: sessions),
                const SizedBox(height: 16),
                _MilestonesCard(totalWorkouts: sessions.length),
                const SizedBox(height: 16),
                _PersonalRecordsCard(sessions: sessions),
              ],
              const SizedBox(height: 24),
              Text('WORKOUT HISTORY',
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(letterSpacing: 1.0)),
              const SizedBox(height: 8),
              if (sessions.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No workouts yet.\nComplete your first session to see it here.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              else
                for (final session in sessions) ...[
                  _SessionCard(session: session),
                  const SizedBox(height: 12),
                ],
            ],
          );
        },
      ),
    );
  }
}

class _ProgressSummaryCard extends StatelessWidget {
  final int weekCount;
  final int monthCount;
  final int streak;
  const _ProgressSummaryCard({
    required this.weekCount,
    required this.monthCount,
    required this.streak,
  });

  @override
  Widget build(BuildContext context) {
    final challenge = context.watch<ChallengeProvider>().active;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _StatTile(label: 'This Week', value: '$weekCount'),
                _StatTile(label: 'This Month', value: '$monthCount'),
                _StatTile(label: 'Streak', value: '${streak}d'),
              ],
            ),
            if (challenge != null) ...[
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    challenge.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${(challenge.progressPercent * 100).round()}% complete',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(label, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}

/// How many of the last 30 calendar days had a completed session, framed
/// as a 0-100 score with a comparison to the prior 30-day window, plus a
/// plain-language monthly recap ("You completed N workouts this month").
class _ConsistencyCard extends StatelessWidget {
  final List<WorkoutSession> sessions;
  const _ConsistencyCard({required this.sessions});

  bool _trainedOn(DateTime day) => sessions.any((s) =>
      s.date.year == day.year && s.date.month == day.month && s.date.day == day.day);

  int _daysTrainedInWindow(DateTime today, int startDaysAgo, int endDaysAgoExclusive) {
    var count = 0;
    for (var i = startDaysAgo; i < endDaysAgoExclusive; i++) {
      if (_trainedOn(today.subtract(Duration(days: i)))) count++;
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final score = (_daysTrainedInWindow(today, 0, 30) / 30 * 100).round();
    final prevScore = (_daysTrainedInWindow(today, 30, 60) / 30 * 100).round();
    final delta = score - prevScore;

    final thisMonthCount =
        sessions.where((s) => s.date.year == now.year && s.date.month == now.month).length;
    final lastMonth = DateTime(now.year, now.month - 1, 1);
    final lastMonthCount = sessions
        .where((s) => s.date.year == lastMonth.year && s.date.month == lastMonth.month)
        .length;

    String recapLine = thisMonthCount == 0
        ? 'No workouts logged this month yet.'
        : 'You completed $thisMonthCount workout${thisMonthCount == 1 ? '' : 's'} this month.';
    String? deltaLine;
    if (lastMonthCount > 0 && thisMonthCount > 0) {
      final pct = ((thisMonthCount - lastMonthCount) / lastMonthCount * 100).round();
      if (pct > 0) {
        deltaLine = "That's $pct% more than last month.";
      } else if (pct < 0) {
        deltaLine = "That's ${pct.abs()}% fewer than last month.";
      } else {
        deltaLine = 'Same as last month — keep it up.';
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ScoreRing(score: score),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CONSISTENCY',
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(letterSpacing: 1.0)),
                  const SizedBox(height: 6),
                  Text(recapLine, style: Theme.of(context).textTheme.titleMedium),
                  if (deltaLine != null) ...[
                    const SizedBox(height: 4),
                    Text(deltaLine, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                  if (delta != 0) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          delta > 0 ? Icons.trending_up : Icons.trending_down,
                          size: 16,
                          color: c.accent,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${delta > 0 ? '+' : ''}$delta pts vs previous 30 days',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small animated ring showing a 0-100 score, with the number centered.
class _ScoreRing extends StatelessWidget {
  final int score;
  const _ScoreRing({required this.score});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final value = (score / 100).clamp(0.0, 1.0);
    return SizedBox(
      width: 76,
      height: 76,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, animatedValue, _) => SizedBox(
              width: 76,
              height: 76,
              child: CircularProgressIndicator(
                value: animatedValue,
                strokeWidth: 7,
                strokeCap: StrokeCap.round,
                backgroundColor: c.fill,
                valueColor: AlwaysStoppedAnimation(c.accent),
              ),
            ),
          ),
          Text('$score%', style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}

/// Total all-time completed workouts, with progress toward the next
/// round-number milestone.
class _MilestonesCard extends StatelessWidget {
  final int totalWorkouts;
  const _MilestonesCard({required this.totalWorkouts});

  static const _milestones = [10, 25, 50, 100, 250, 500, 1000];

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final next = _milestones.firstWhere((m) => m > totalWorkouts, orElse: () => 0);
    final prev = _milestones.lastWhere((m) => m <= totalWorkouts, orElse: () => 0);
    final atMax = next == 0;
    final progress = atMax ? 1.0 : (totalWorkouts - prev) / (next - prev);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.military_tech_outlined, size: 16, color: c.accent),
                const SizedBox(width: 6),
                Text('MILESTONES',
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(letterSpacing: 1.0)),
              ],
            ),
            const SizedBox(height: 10),
            Text('$totalWorkouts workout${totalWorkouts == 1 ? '' : 's'} completed',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: c.fill,
                color: c.accent,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              atMax
                  ? "You've passed every milestone — legendary consistency."
                  : '$totalWorkouts / $next to your next milestone',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _PersonalRecordsCard extends StatelessWidget {
  final List<WorkoutSession> sessions;
  const _PersonalRecordsCard({required this.sessions});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    // Heaviest set ever logged per exercise.
    final Map<String, SetLog> best = {};
    for (final session in sessions) {
      for (final s in session.sets) {
        final current = best[s.exerciseId];
        if (current == null || s.weight > current.weight) {
          best[s.exerciseId] = s;
        }
      }
    }
    if (best.isEmpty) return const SizedBox.shrink();

    final unit = context.watch<WorkoutProvider>().weightUnit;
    final unitLabel = unit == WeightUnit.kg ? 'kg' : 'lbs';
    double displayWeight(double lbs) => unit == WeightUnit.kg ? lbs / 2.20462 : lbs;

    final entries = best.entries.toList()
      ..sort((a, b) => b.value.weight.compareTo(a.value.weight));
    final top = entries.take(5).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('PERSONAL RECORDS',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(letterSpacing: 1.0)),
            const SizedBox(height: 12),
            for (final entry in top) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(Icons.emoji_events_outlined, size: 16, color: c.accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        exerciseLibrary
                            .firstWhere((e) => e.id == entry.key,
                                orElse: () => exerciseLibrary.first)
                            .name,
                        style: Theme.of(context).textTheme.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Builder(builder: (context) {
                      final w = displayWeight(entry.value.weight);
                      return Text(
                        '${w.toStringAsFixed(w % 1 == 0 ? 0 : 1)} $unitLabel × ${entry.value.reps}',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final WorkoutSession session;
  const _SessionCard({required this.session});

  String _dayName() {
    for (final p in samplePrograms) {
      for (final d in p.days) {
        if (d.id == session.workoutDayId) {
          return '${d.name} · ${d.description}';
        }
      }
    }
    return session.workoutDayId;
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    // Weights are stored in lbs; display in the user's chosen unit.
    final unit = context.watch<WorkoutProvider>().weightUnit;
    final unitLabel = unit == WeightUnit.kg ? 'kg' : 'lbs';
    double displayWeight(double lbs) =>
        unit == WeightUnit.kg ? lbs / 2.20462 : lbs;

    // Group sets by exercise
    final Map<String, List<SetLog>> byExercise = {};
    for (final s in session.sets) {
      byExercise.putIfAbsent(s.exerciseId, () => []).add(s);
    }

    return Card(
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        title: Text(_dayName(), style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(
          _formatDate(session.date),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${session.sets.length} sets',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            IconButton(
              icon: const Icon(Icons.share_outlined, size: 20),
              tooltip: 'Share workout',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ShareWorkoutScreen(
                    session: session,
                    workoutTitle: _dayName(),
                  ),
                ),
              ),
            ),
          ],
        ),
        children: byExercise.entries.map((entry) {
          final exerciseName = exerciseLibrary
                  .firstWhere(
                    (e) => e.id == entry.key,
                    orElse: () => exerciseLibrary.first,
                  )
                  .name;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Divider(height: 20, color: Color(0xFFEDEAE5)),
              Text(exerciseName, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...entry.value.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Text(
                          'Set ${s.setNumber}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(width: 16),
                        Builder(builder: (context) {
                          final w = displayWeight(s.weight);
                          return Text(
                            '${w.toStringAsFixed(w % 1 == 0 ? 0 : 1)} $unitLabel × ${s.reps} reps',
                            style: Theme.of(context).textTheme.bodyMedium,
                          );
                        }),
                        if (s.notes != null) ...[
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              s.notes!,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontStyle: FontStyle.italic,
                                    color: const Color(0xFF9E9E9E),
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ],
                    ),
                  )),
            ],
          );
        }).toList(),
      ),
    );
  }
}
