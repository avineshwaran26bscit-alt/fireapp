import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class LearningModulesScreen extends StatefulWidget {
  const LearningModulesScreen({super.key});

  @override
  State<LearningModulesScreen> createState() => _LearningModulesScreenState();
}

class _LearningModulesScreenState extends State<LearningModulesScreen> {
  static const _storageKey = 'fire_wise_learning_lessons';

  String _selectedLevel = 'Beginner';
  Set<String> _completed = {};

  static const _modules = <String, List<(String, String, String, IconData)>>{
    'Beginner': [
      (
        'b_triangle',
        'The Fire Triangle',
        'Learn how Heat, Fuel, and Oxygen combine to start and sustain a fire.',
        Icons.whatshot_rounded,
      ),
      (
        'b_alarms',
        'Smoke Alarms & Early Warning',
        'Where to install alarms, how to test them monthly, and when to replace batteries.',
        Icons.sensors_rounded,
      ),
      (
        'b_stop_drop',
        'Stop, Drop & Roll',
        'The essential personal response if your clothing ever catches fire.',
        Icons.accessibility_new_rounded,
      ),
      (
        'b_numbers',
        'Calling Emergency Services',
        'Know your local fire number (911 / 112 / 101) and what details to report.',
        Icons.phone_in_talk_rounded,
      ),
    ],
    'Intermediate': [
      (
        'i_classes',
        'Fire Classes (A–K)',
        'Distinguish solids, flammable liquids, electrical, metal, and cooking oil fires.',
        Icons.category_rounded,
      ),
      (
        'i_extinguishers',
        'Choosing the Right Extinguisher',
        'Match Water, Foam, CO₂, Dry Powder, and Wet Chemical units safely.',
        Icons.fire_extinguisher_rounded,
      ),
      (
        'i_pass',
        'Using the P.A.S.S. Technique',
        'Pull, Aim low, Squeeze evenly, and Sweep side to side at the base of the fire.',
        Icons.pan_tool_alt_rounded,
      ),
      (
        'i_evac',
        'Evacuation & Smoke Safety',
        'Stay low under smoke, test closed doors, use stairs, and meet at the assembly point.',
        Icons.directions_run_rounded,
      ),
    ],
    'Advanced': [
      (
        'a_race',
        'R.A.C.E. Incident Response',
        'Coordinate Rescue, Alarm, Contain, and Evacuate/Extinguish in larger buildings.',
        Icons.health_and_safety_rounded,
      ),
      (
        'a_risk',
        'Hazard & Risk Assessment',
        'Spot overloaded circuits, improper chemical storage, and blocked fire doors before incidents occur.',
        Icons.fact_check_rounded,
      ),
      (
        'a_drills',
        'Leading Evacuation Drills',
        'Assign floor wardens, support vulnerable occupants, and verify headcounts outside.',
        Icons.groups_rounded,
      ),
      (
        'a_audit',
        'Equipment Inspection & Maintenance',
        'Track extinguisher service tags, pressure gauges, emergency lighting, and hydrant access.',
        Icons.verified_user_rounded,
      ),
    ],
  };

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_storageKey) ?? const [];
    if (!mounted) return;
    setState(() => _completed = saved.toSet());
  }

  Future<void> _toggle(String id) async {
    final updated = Set<String>.from(_completed);
    if (!updated.add(id)) {
      updated.remove(id);
    }
    setState(() => _completed = updated);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, updated.toList());
  }

  Color _levelColor(String level) => switch (level) {
        'Beginner' => AppTheme.safeGreen,
        'Intermediate' => AppTheme.amber,
        _ => AppTheme.fireRed,
      };

  @override
  Widget build(BuildContext context) {
    final lessons = _modules[_selectedLevel]!;
    final levelDone = lessons.where((l) => _completed.contains(l.$1)).length;
    final levelProgress = lessons.isEmpty ? 0.0 : levelDone / lessons.length;
    final color = _levelColor(_selectedLevel);

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Modules')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _modules.keys.map((level) {
                final selected = level == _selectedLevel;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: AppTheme.darkNavy,
                    labelStyle: TextStyle(
                      color: selected ? AppTheme.pureWhite : AppTheme.darkNavy,
                      fontWeight: FontWeight.w700,
                    ),
                    label: Text(level),
                    onSelected: (_) => setState(() => _selectedLevel = level),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$_selectedLevel Progress',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      Text(
                        '$levelDone/${lessons.length} completed',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: levelProgress,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                    color: color,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...lessons.map((lesson) {
            final done = _completed.contains(lesson.$1);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: done,
                  onChanged: (_) => _toggle(lesson.$1),
                  controlAffinity: ListTileControlAffinity.trailing,
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: done ? AppTheme.safeGreen : AppTheme.darkNavy,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      lesson.$4,
                      color: AppTheme.pureWhite,
                      size: 22,
                    ),
                  ),
                  title: Text(
                    lesson.$2,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      decoration: done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(lesson.$3),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
