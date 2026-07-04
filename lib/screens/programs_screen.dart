import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../data/sample_programs.dart';
import '../models/program.dart';
import '../models/user_profile.dart';
import '../providers/profile_provider.dart';
import '../services/database_service.dart';
import '../theme/app_colors.dart';
import 'program_editor_screen.dart';

/// "My Programs" tab: pick the active program, create your own, and
/// edit or delete custom ones.
class ProgramsScreen extends StatefulWidget {
  const ProgramsScreen({super.key});

  @override
  State<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends State<ProgramsScreen> {
  List<Program> _custom = [];
  String? _selectedId;
  WorkoutCategory? _categoryFilter;
  bool _fitsScheduleOnly = false;

  /// Whether [p] fits the user's preferred workout length / days-per-week
  /// from their profile. True (no filtering) if neither preference is set.
  bool _fitsSchedule(Program p, UserProfile profile) {
    final minM = profile.preferredMinMinutes;
    final maxM = profile.preferredMaxMinutes;
    final daysPerWeek = profile.preferredDaysPerWeek;
    if (minM == null && maxM == null && daysPerWeek == null) return true;
    if (p.days.isEmpty) return false;

    if (daysPerWeek != null && (p.days.length - daysPerWeek).abs() > 1) {
      return false;
    }
    if (minM != null || maxM != null) {
      final avgMinutes =
          p.days.fold<int>(0, (s, d) => s + d.estimatedMinutes) ~/ p.days.length;
      if (minM != null && avgMinutes < minM) return false;
      if (maxM != null && avgMinutes > maxM) return false;
    }
    return true;
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = DatabaseService.instance;
    final custom = await db.getCustomPrograms();
    final selected = await db.getSelectedProgramId();
    if (mounted) {
      setState(() {
        _custom = custom;
        _selectedId = selected ?? samplePrograms.first.id;
      });
    }
  }

  Future<void> _select(Program p) async {
    await DatabaseService.instance.saveSelectedProgramId(p.id);
    setState(() => _selectedId = p.id);
  }

  Future<void> _createProgram() async {
    const uuid = Uuid();
    final program = Program(
      id: uuid.v4(),
      name: 'My Program',
      level: UserLevel.intermediate,
      days: [
        WorkoutDay(
          id: uuid.v4(),
          name: 'Day 1',
          description: 'Workout',
          estimatedMinutes: 45,
          exercises: [],
        ),
      ],
    );
    await DatabaseService.instance.saveCustomProgram(program);
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProgramEditorScreen(program: program)),
    );
    _load();
  }

  Future<void> _editProgram(Program p) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProgramEditorScreen(program: p)),
    );
    _load();
  }

  Future<void> _deleteProgram(Program p) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete program?'),
        content: Text('"${p.name}" will be removed. Workout history is kept.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await DatabaseService.instance.deleteCustomProgram(p.id);
    // If the deleted program was active, fall back to the default.
    if (_selectedId == p.id) {
      await DatabaseService.instance
          .saveSelectedProgramId(samplePrograms.first.id);
    }
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final profile = context.watch<ProfileProvider>().profile;
    bool matchesFilters(Program p) =>
        (_categoryFilter == null || p.category == _categoryFilter) &&
        (!_fitsScheduleOnly || _fitsSchedule(p, profile));

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 8),
          Text('Programs', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _CategoryChip(
                  label: 'All',
                  selected: _categoryFilter == null,
                  onTap: () => setState(() => _categoryFilter = null),
                ),
                for (final cat in WorkoutCategory.values) ...[
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: cat.label,
                    selected: _categoryFilter == cat,
                    onTap: () => setState(() => _categoryFilter = cat),
                  ),
                ],
              ],
            ),
          ),
          if (profile.preferredMinMinutes != null ||
              profile.preferredMaxMinutes != null ||
              profile.preferredDaysPerWeek != null) ...[
            const SizedBox(height: 8),
            _CategoryChip(
              label: 'Fits My Schedule',
              selected: _fitsScheduleOnly,
              onTap: () => setState(() => _fitsScheduleOnly = !_fitsScheduleOnly),
            ),
          ],
          const SizedBox(height: 16),
          Text('BUILT IN',
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(letterSpacing: 1.0)),
          const SizedBox(height: 8),
          ...samplePrograms
              .where(matchesFilters)
              .map((p) => _ProgramCard(
                program: p,
                selected: p.id == _selectedId,
                onSelect: () => _select(p),
              )),
          const SizedBox(height: 16),
          Text('MY PROGRAMS',
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(letterSpacing: 1.0)),
          const SizedBox(height: 8),
          if (_custom.where(matchesFilters).isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Nothing here yet — build your own program.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ..._custom
              .where(matchesFilters)
              .map((p) => _ProgramCard(
                program: p,
                selected: p.id == _selectedId,
                onSelect: () => _select(p),
                onEdit: () => _editProgram(p),
                onDelete: () => _deleteProgram(p),
              )),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _createProgram,
            icon: Icon(Icons.add, size: 18, color: c.ink),
            label: Text('New Program',
                style: TextStyle(color: c.ink)),
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: BorderSide(color: c.border),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgramCard extends StatelessWidget {
  final Program program;
  final bool selected;
  final VoidCallback onSelect;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const _ProgramCard({
    required this.program,
    required this.selected,
    required this.onSelect,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dayCount = program.days.length;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onSelect,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                size: 20,
                color: selected ? c.accent : c.borderStrong,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(program.name,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(program.subcategory,
                        style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: c.fill,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$dayCount ${dayCount == 1 ? 'day' : 'days'}',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: c.muted),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: c.accent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            program.category.label,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: c.accent),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: c.fill,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            program.goal.label,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: c.muted),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (onEdit != null)
                IconButton(
                  icon: Icon(Icons.edit_outlined,
                      size: 18, color: c.muted),
                  onPressed: onEdit,
                ),
              if (onDelete != null)
                IconButton(
                  icon: Icon(Icons.delete_outline,
                      size: 18, color: c.muted),
                  onPressed: onDelete,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? c.accent : c.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? c.accent : c.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: selected ? c.onAccent : c.muted,
          ),
        ),
      ),
    );
  }
}
