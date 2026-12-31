import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class SafetyInspectionScreen extends StatefulWidget {
  const SafetyInspectionScreen({super.key});

  @override
  State<SafetyInspectionScreen> createState() => _SafetyInspectionScreenState();
}

class _SafetyInspectionScreenState extends State<SafetyInspectionScreen> {
  static const _storageKey = 'fire_wise_safety_inspection';

  static const _groups = <String, List<(String, String, IconData)>>{
    'Fire Alarms': [
      ('alarm_test', 'Test button sounds alarm clearly across rooms.', Icons.volume_up_rounded),
      ('alarm_battery', 'Batteries checked and replaced within the last year.', Icons.battery_std_rounded),
      ('alarm_coverage', 'Alarms installed on every floor and near sleeping areas.', Icons.sensors_rounded),
    ],
    'Emergency Exits': [
      ('exit_signs', 'Exit signs are clearly visible and properly lit.', Icons.exit_to_app_rounded),
      ('exit_unlocked', 'Exit doors open easily from inside without a key.', Icons.lock_open_rounded),
      ('exit_clear', 'No furniture, boxes, or locks blocking exit doors.', Icons.door_front_door_outlined),
    ],
    'Extinguisher Accessibility': [
      ('ext_location', 'Extinguisher is visible, mounted, and unobstructed.', Icons.fire_extinguisher_rounded),
      ('ext_gauge', 'Pressure gauge needle sits inside the green ready zone.', Icons.speed_rounded),
      ('ext_seal', 'Safety pin and tamper seal are intact with valid service tag.', Icons.verified_outlined),
    ],
    'Evacuation Routes': [
      ('route_hallways', 'Hallways and stairwells are completely clear of clutter.', Icons.stairs_rounded),
      ('route_map', 'Evacuation map is posted and up to date.', Icons.map_outlined),
      ('route_assembly', 'Everyone knows the safe outdoor assembly point.', Icons.groups_rounded),
    ],
  };

  Set<String> _checked = {};

  int get _totalCount =>
      _groups.values.fold(0, (sum, list) => sum + list.length);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_storageKey) ?? const [];
    if (!mounted) return;
    setState(() => _checked = saved.toSet());
  }

  Future<void> _toggle(String id) async {
    final updated = Set<String>.from(_checked);
    if (!updated.add(id)) {
      updated.remove(id);
    }
    setState(() => _checked = updated);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, updated.toList());
  }

  Future<void> _reset() async {
    setState(() => _checked = {});
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }

  @override
  Widget build(BuildContext context) {
    final total = _totalCount;
    final progress = total == 0 ? 0.0 : _checked.length / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety Inspection'),
        actions: [
          IconButton(
            tooltip: 'Reset inspection',
            onPressed: _checked.isEmpty ? null : _reset,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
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
                        'Inspection Progress',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppTheme.safeGreen,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                    color: AppTheme.safeGreen,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_checked.length} of $total inspection checks passed.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._groups.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.key,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...entry.value.map((item) {
                    final isChecked = _checked.contains(item.$1);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: CheckboxListTile(
                          value: isChecked,
                          onChanged: (_) => _toggle(item.$1),
                          controlAffinity: ListTileControlAffinity.leading,
                          secondary: Icon(
                            item.$3,
                            color: isChecked
                                ? AppTheme.safeGreen
                                : AppTheme.darkNavy,
                          ),
                          title: Text(
                            item.$2,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              decoration:
                                  isChecked ? TextDecoration.lineThrough : null,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
