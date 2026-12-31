import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class EmergencyKitScreen extends StatefulWidget {
  const EmergencyKitScreen({super.key});

  @override
  State<EmergencyKitScreen> createState() => _EmergencyKitScreenState();
}

class _EmergencyKitScreenState extends State<EmergencyKitScreen> {
  static const _storageKey = 'fire_wise_emergency_kit';

  static const _items = <(String, String, String, IconData)>[
    (
      'flashlight',
      'Flashlight & Spare Batteries',
      'Essential if power goes out or smoke lowers visibility.',
      Icons.flashlight_on_rounded,
    ),
    (
      'water',
      'Bottled Drinking Water',
      'At least 1–2 liters per person for immediate hydration.',
      Icons.water_drop_rounded,
    ),
    (
      'first_aid',
      'First-Aid Supplies',
      'Bandages, antiseptic wipes, burn gel, and sterile gauze.',
      Icons.medical_services_rounded,
    ),
    (
      'documents',
      'Essential Documents',
      'Copies of IDs, insurance policies, and medical details in a waterproof/fireproof pouch.',
      Icons.description_rounded,
    ),
    (
      'whistle',
      'Emergency Whistle',
      'Signals rescuers quickly without shouting through smoke.',
      Icons.campaign_rounded,
    ),
    (
      'masks',
      'Face Masks / Cloths',
      'Helps cover your nose and mouth from dust and light smoke.',
      Icons.masks_rounded,
    ),
    (
      'charger',
      'Portable Power Bank & Cable',
      'Keeps your phone charged to call emergency services and family.',
      Icons.battery_charging_full_rounded,
    ),
    (
      'contacts',
      'Written Emergency Contacts',
      'Fire department, family, doctor, and neighbor phone numbers.',
      Icons.contact_phone_rounded,
    ),
    (
      'shoes',
      'Sturdy Shoes',
      'Keep near your bed to protect feet from glass or hot debris.',
      Icons.hiking_rounded,
    ),
  ];

  Set<String> _checked = {};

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
    final progress = _items.isEmpty ? 0.0 : _checked.length / _items.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Kit Checklist'),
        actions: [
          IconButton(
            tooltip: 'Reset checklist',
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
                        'Kit Readiness',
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
                    '${_checked.length} of ${_items.length} emergency items packed.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ..._items.map((item) {
            final isChecked = _checked.contains(item.$1);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: isChecked,
                  onChanged: (_) => _toggle(item.$1),
                  controlAffinity: ListTileControlAffinity.leading,
                  secondary: Icon(
                    item.$4,
                    color: isChecked ? AppTheme.safeGreen : AppTheme.fireRed,
                  ),
                  title: Text(
                    item.$2,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      decoration: isChecked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(item.$3),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
