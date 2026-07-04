import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/challenge.dart';
import '../providers/challenge_provider.dart';
import '../theme/app_colors.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChallengeProvider>();
    if (!provider.loaded) {
      return const Center(child: CircularProgressIndicator());
    }
    final active = provider.active;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Challenges', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 4),
          Text(
            active == null
                ? 'Pick a challenge to start.'
                : '${active.totalDays - active.daysElapsed} days left',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          if (active != null)
            _ActiveChallengeCard(challenge: active, provider: provider)
          else
            _ChallengePicker(provider: provider),
          if (provider.history.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text('PAST CHALLENGES',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(letterSpacing: 1.0)),
            const SizedBox(height: 8),
            for (final c in provider.history.reversed)
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(c.name),
                  subtitle: Text(
                      '${(c.progressPercent * 100).round()}% complete · best streak ${c.streak}d'),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _ChallengePicker extends StatelessWidget {
  final ChallengeProvider provider;
  const _ChallengePicker({required this.provider});

  static const _types = [
    (ChallengeType.weekend, 'Hit 2 workouts, water, protein, and recovery over the weekend.'),
    (ChallengeType.day30, 'A month of daily check-ins and consistency.'),
    (ChallengeType.day60, 'Two months — built for bigger habit change.'),
    (ChallengeType.day75, 'The full mental-toughness stretch.'),
    (ChallengeType.day90, 'A full quarter of training.'),
    (ChallengeType.custom, 'Set your own length, name, and checklist.'),
  ];

  Future<void> _start(BuildContext context, ChallengeType type) async {
    if (type == ChallengeType.custom) {
      final nameCtrl = TextEditingController();
      final daysCtrl = TextEditingController(text: '30');
      final result = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Custom Challenge'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Challenge name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: daysCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Length (days)'),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel')),
            ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Start')),
          ],
        ),
      );
      if (result == true) {
        await provider.startChallenge(
          type: ChallengeType.custom,
          customName: nameCtrl.text,
          customDays: int.tryParse(daysCtrl.text) ?? 30,
        );
      }
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Start ${type.label}?'),
        content: Text('${type.defaultDays} days, starting today.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Start')),
        ],
      ),
    );
    if (confirmed == true) {
      await provider.startChallenge(type: type);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      children: [
        for (final (type, desc) in _types) ...[
          Card(
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => _start(context, type),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.flag_outlined, color: c.accent),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(type.label, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Text(desc, style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: c.borderStrong),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _ActiveChallengeCard extends StatefulWidget {
  final Challenge challenge;
  final ChallengeProvider provider;
  const _ActiveChallengeCard({required this.challenge, required this.provider});

  @override
  State<_ActiveChallengeCard> createState() => _ActiveChallengeCardState();
}

class _ActiveChallengeCardState extends State<_ActiveChallengeCard> {
  late final TextEditingController _reflectionCtrl;

  @override
  void initState() {
    super.initState();
    _reflectionCtrl =
        TextEditingController(text: widget.challenge.logFor(DateTime.now()).reflection ?? '');
  }

  @override
  void dispose() {
    _reflectionCtrl.dispose();
    super.dispose();
  }

  Future<void> _toggleItem(String item) async {
    final total = widget.challenge.checklistItems.length;
    final beforeCount = widget.challenge.logFor(DateTime.now()).checkedItems.length;
    await widget.provider.toggleItem(item);
    if (total == 0 || beforeCount >= total) return;
    final afterCount =
        widget.provider.active?.logFor(DateTime.now()).checkedItems.length ?? 0;
    if (afterCount >= total && mounted) {
      _celebrate(isFinalDay: widget.challenge.daysElapsed >= widget.challenge.totalDays);
    }
  }

  void _celebrate({required bool isFinalDay}) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _CelebrationOverlay(
        isFinalDay: isFinalDay,
        onDone: () => entry.remove(),
      ),
    );
    overlay.insert(entry);
  }

  Future<void> _confirmEnd(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End this challenge?'),
        content: Text(
            'Your progress (${(widget.challenge.progressPercent * 100).round()}%) will be saved to your history.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('End Challenge')),
        ],
      ),
    );
    if (confirmed == true) await widget.provider.endChallenge();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final challenge = widget.challenge;
    final today = challenge.logFor(DateTime.now());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(challenge.name, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _DayProgressRing(
                      daysElapsed: challenge.daysElapsed,
                      totalDays: challenge.totalDays,
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${(challenge.progressPercent * 100).round()}% complete',
                              style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.local_fire_department, size: 16, color: c.accent),
                              const SizedBox(width: 4),
                              Text('${challenge.streak} day streak',
                                  style: Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('TODAY', style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0)),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              for (final item in challenge.checklistItems)
                CheckboxListTile(
                  value: today.checkedItems.contains(item),
                  onChanged: (_) => _toggleItem(item),
                  title: Text(item),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Reflection (optional)',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                TextField(
                  controller: _reflectionCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                      hintText: 'How did today go?'),
                  onChanged: (v) => widget.provider.setReflection(v),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => _confirmEnd(context),
            child: const Text('End Challenge'),
          ),
        ),
      ],
    );
  }
}

/// A circular "Day X of Y" indicator, animating in from 0 on first build.
class _DayProgressRing extends StatelessWidget {
  final int daysElapsed;
  final int totalDays;

  const _DayProgressRing({required this.daysElapsed, required this.totalDays});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final value = totalDays <= 0 ? 0.0 : (daysElapsed / totalDays).clamp(0.0, 1.0);
    return SizedBox(
      width: 92,
      height: 92,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, animatedValue, _) => SizedBox(
              width: 92,
              height: 92,
              child: CircularProgressIndicator(
                value: animatedValue,
                strokeWidth: 8,
                strokeCap: StrokeCap.round,
                backgroundColor: c.fill,
                valueColor: AlwaysStoppedAnimation(c.accent),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$daysElapsed', style: Theme.of(context).textTheme.titleLarge),
              Text('of $totalDays', style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}

/// A brief, self-dismissing celebration banner shown when today's checklist
/// is fully checked off — bigger framing if it's also the challenge's final day.
class _CelebrationOverlay extends StatefulWidget {
  final bool isFinalDay;
  final VoidCallback onDone;

  const _CelebrationOverlay({required this.isFinalDay, required this.onDone});

  @override
  State<_CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<_CelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.6, end: 1.05).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 35,
      ),
      TweenSequenceItem(tween: Tween(begin: 1.05, end: 1.0), weight: 10),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 35),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.92), weight: 20),
    ]).animate(_controller);
    _opacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 15),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 65),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 20),
    ]).animate(_controller);
    _controller.forward().whenComplete(widget.onDone);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return IgnorePointer(
      child: Align(
        alignment: const Alignment(0, -0.35),
        child: FadeTransition(
          opacity: _opacity,
          child: ScaleTransition(
            scale: _scale,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              decoration: BoxDecoration(
                color: c.card,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    widget.isFinalDay ? Icons.emoji_events : Icons.local_fire_department,
                    color: c.accent,
                    size: widget.isFinalDay ? 32 : 28,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    widget.isFinalDay ? 'Challenge Complete!' : 'Day Complete!',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
