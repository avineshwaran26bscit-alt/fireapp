import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class _ReminderItem {
  _ReminderItem({
    required this.id,
    required this.title,
    required this.category,
    required this.frequency,
    required this.enabled,
  });

  final String id;
  final String title;
  final String category;
  final String frequency;
  bool enabled;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'frequency': frequency,
        'enabled': enabled,
      };

  factory _ReminderItem.fromJson(Map<String, dynamic> json) => _ReminderItem(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        frequency: json['frequency'] as String,
        enabled: json['enabled'] as bool? ?? true,
      );
}

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  static const _storageKey = 'fire_wise_reminders';

  List<_ReminderItem> _reminders = [];

  static List<_ReminderItem> _defaults() => [
        _ReminderItem(
          id: 'ext_gauge',
          title: 'Check extinguisher pressure gauge (green zone)',
          category: 'Extinguisher Inspection',
          frequency: 'Monthly',
          enabled: true,
        ),
        _ReminderItem(
          id: 'ext_service',
          title: 'Schedule annual extinguisher service & inspection',
          category: 'Extinguisher Inspection',
          frequency: 'Yearly',
          enabled: true,
        ),
        _ReminderItem(
          id: 'alarm_test',
          title: 'Test smoke alarms & replace weak batteries',
          category: 'Safety Awareness',
          frequency: 'Monthly',
          enabled: true,
        ),
        _ReminderItem(
          id: 'cord_check',
          title: 'Inspect cords, sockets & power strips for damage',
          category: 'Safety Awareness',
          frequency: 'Quarterly',
          enabled: true,
        ),
        _ReminderItem(
          id: 'evac_drill',
          title: 'Practice home/office evacuation route & assembly point',
          category: 'Emergency Preparedness',
          frequency: 'Every 6 Months',
          enabled: true,
        ),
        _ReminderItem(
          id: 'kit_refresh',
          title: 'Refresh emergency kit water, batteries & first-aid items',
          category: 'Emergency Preparedness',
          frequency: 'Every 6 Months',
          enabled: true,
        ),
      ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      if (!mounted) return;
      setState(() => _reminders = _defaults());
      return;
    }
    final list = (jsonDecode(raw) as List<dynamic>)
        .map((e) => _ReminderItem.fromJson(e as Map<String, dynamic>))
        .toList();
    if (!mounted) return;
    setState(() => _reminders = list);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(_reminders.map((r) => r.toJson()).toList()),
    );
  }

  void _toggle(_ReminderItem item, bool value) {
    setState(() => item.enabled = value);
    _save();
  }

  void _delete(_ReminderItem item) {
    setState(() => _reminders.removeWhere((r) => r.id == item.id));
    _save();
  }

  Future<void> _addReminderDialog() async {
    final controller = TextEditingController();
    var category = 'Extinguisher Inspection';
    var frequency = 'Monthly';

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('New Reminder'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: 'Reminder title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Extinguisher Inspection',
                    child: Text('Extinguisher Inspection'),
                  ),
                  DropdownMenuItem(
                    value: 'Safety Awareness',
                    child: Text('Safety Awareness'),
                  ),
                  DropdownMenuItem(
                    value: 'Emergency Preparedness',
                    child: Text('Emergency Preparedness'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setDialogState(() => category = v);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: frequency,
                decoration: const InputDecoration(
                  labelText: 'Frequency',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Weekly', child: Text('Weekly')),
                  DropdownMenuItem(value: 'Monthly', child: Text('Monthly')),
                  DropdownMenuItem(value: 'Quarterly', child: Text('Quarterly')),
                  DropdownMenuItem(
                    value: 'Every 6 Months',
                    child: Text('Every 6 Months'),
                  ),
                  DropdownMenuItem(value: 'Yearly', child: Text('Yearly')),
                ],
                onChanged: (v) {
                  if (v != null) setDialogState(() => frequency = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (created == true && controller.text.trim().isNotEmpty) {
      setState(() {
        _reminders.insert(
          0,
          _ReminderItem(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            title: controller.text.trim(),
            category: category,
            frequency: frequency,
            enabled: true,
          ),
        );
      });
      await _save();
    }
    controller.dispose();
  }

  IconData _categoryIcon(String category) => switch (category) {
        'Extinguisher Inspection' => Icons.fire_extinguisher_rounded,
        'Safety Awareness' => Icons.campaign_rounded,
        _ => Icons.shield_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final activeCount = _reminders.where((r) => r.enabled).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Reminders')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addReminderDialog,
        backgroundColor: AppTheme.fireRed,
        foregroundColor: AppTheme.pureWhite,
        icon: const Icon(Icons.add_alarm_rounded),
        label: const Text('Add Reminder'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 92),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.darkNavy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.notifications_active_rounded,
                  color: AppTheme.fireRed,
                  size: 30,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '$activeCount of ${_reminders.length} fire safety reminders active.',
                    style: const TextStyle(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ..._reminders.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: SwitchListTile(
                  value: item.enabled,
                  onChanged: (v) => _toggle(item, v),
                  activeThumbColor: AppTheme.fireRed,
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: item.enabled
                          ? AppTheme.darkNavy
                          : AppTheme.slateBorder,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _categoryIcon(item.category),
                      color: item.enabled
                          ? AppTheme.pureWhite
                          : AppTheme.navyMuted,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Row(
                      children: [
                        Text(
                          '${item.category} • ${item.frequency}',
                          style: const TextStyle(fontSize: 12),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => _delete(item),
                          child: const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                            color: AppTheme.navyMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
