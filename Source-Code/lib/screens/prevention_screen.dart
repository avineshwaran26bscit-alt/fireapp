import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';
import 'safety_inspection_screen.dart';

class PreventionScreen extends StatefulWidget {
  const PreventionScreen({
    super.key,
    required this.checkedIds,
    required this.onToggle,
  });

  final Set<String> checkedIds;
  final ValueChanged<String> onToggle;

  @override
  State<PreventionScreen> createState() => _PreventionScreenState();
}

class _PreventionScreenState extends State<PreventionScreen> {
  String _selectedPlace = 'Homes';

  static const _places = <String, List<(String, IconData)>>{
    'Homes': [
      ('Never leave cooking unattended; keep towels and curtains away from flames.', Icons.soup_kitchen_rounded),
      ('Test smoke alarms monthly and replace batteries every year.', Icons.sensors_rounded),
      ('Avoid overloading wall sockets or daisy-chaining power strips.', Icons.power_rounded),
      ('Store matches, lighters, and flammable liquids away from children and heat.', Icons.child_care_rounded),
    ],
    'Colleges': [
      ('Follow lab safety rules strictly when handling chemicals and Bunsen burners.', Icons.science_rounded),
      ('Keep hostel corridors, staircases, and fire exits completely clear.', Icons.stairs_rounded),
      ('Avoid unauthorized heaters, candles, or overloaded chargers in dorm rooms.', Icons.electrical_services_rounded),
      ('Know the nearest fire alarm pull station, extinguisher, and assembly point.', Icons.location_on_rounded),
    ],
    'Offices': [
      ('Turn off computers, coffee makers, and heaters at the end of the workday.', Icons.power_settings_new_rounded),
      ('Report frayed cables, warm sockets, or flickering lights to maintenance immediately.', Icons.build_rounded),
      ('Participate actively in scheduled fire drills and evacuation briefings.', Icons.groups_rounded),
      ('Never block sprinkler heads, fire doors, or electrical panels with boxes.', Icons.inventory_2_rounded),
    ],
    'Public Places': [
      ('Spot the two nearest clearly marked emergency exits whenever you enter.', Icons.exit_to_app_rounded),
      ('Report unattended suspicious items, smoke smells, or blocked exits to staff.', Icons.campaign_rounded),
      ('Follow emergency announcements calmly — never push or run in crowds.', Icons.directions_walk_rounded),
      ('Keep fire lanes clear outside malls, cinemas, and hospitals.', Icons.local_shipping_rounded),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final items = FireWiseData.preventionChecklist;
    final progress = items.isEmpty ? 0.0 : widget.checkedIds.length / items.length;
    final tips = _places[_selectedPlace]!;

    return Scaffold(
      appBar: AppBar(title: const Text('Fire Prevention')),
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
                        'Safety Readiness Checklist',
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
                    '${widget.checkedIds.length} of ${items.length} checks completed.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SafetyInspectionScreen(),
                ),
              ),
              icon: const Icon(Icons.fact_check_rounded),
              label: const Text('Run Full Safety Inspection Checklist'),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Prevention Tips by Location',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _places.keys.map((place) {
                final selected = place == _selectedPlace;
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
                    label: Text(place),
                    onSelected: (_) => setState(() => _selectedPlace = place),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),
          ...tips.map(
            (tip) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.fireRed.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(tip.$2, color: AppTheme.fireRed, size: 22),
                  ),
                  title: Text(
                    tip.$1,
                    style: const TextStyle(fontSize: 13.5, height: 1.35),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Interactive Checklist',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ...items.map((item) {
            final checked = widget.checkedIds.contains(item.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: checked,
                  onChanged: (_) => widget.onToggle(item.id),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    item.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      decoration: checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('${item.area} • ${item.tip}'),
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
