import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  static const _primaryContacts = <(String, String, String, IconData, Color)>[
    (
      '101',
      'Fire Emergency (India)',
      'Call immediately for any fire, smoke, gas leak, or rescue emergency.',
      Icons.local_fire_department_rounded,
      AppTheme.fireRed,
    ),
    (
      '112',
      'National Emergency Number (India)',
      'Single pan-India emergency helpline for Fire, Police, and Ambulance.',
      Icons.emergency_rounded,
      AppTheme.darkNavy,
    ),
  ];

  static const _otherContacts = <(String, String, IconData)>[
    ('108', 'Ambulance & Medical Emergency', Icons.medical_services_rounded),
    ('100', 'Police Helpline', Icons.local_police_rounded),
    ('1070', 'State Disaster Management', Icons.warning_amber_rounded),
  ];

  void _copyNumber(BuildContext context, String number, String label) {
    Clipboard.setData(ClipboardData(text: number));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied $label ($number) to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Contacts')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.fireRed,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.phone_in_talk_rounded,
                    color: AppTheme.pureWhite, size: 30),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Always evacuate to a safe location first, then call 101 or 112 immediately.',
                    style: TextStyle(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Primary India Fire & Emergency Helplines',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          ..._primaryContacts.map(
            (contact) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: contact.$5,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          contact.$4,
                          color: AppTheme.pureWhite,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              contact.$1,
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: contact.$5,
                                height: 1.0,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              contact.$2,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              contact.$3,
                              style: const TextStyle(fontSize: 12.5, height: 1.3),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Copy number',
                        onPressed: () =>
                            _copyNumber(context, contact.$1, contact.$2),
                        icon: const Icon(Icons.copy_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Additional Helpful Numbers (India)',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._otherContacts.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.darkNavy,
                    foregroundColor: AppTheme.pureWhite,
                    child: Icon(c.$3, size: 20),
                  ),
                  title: Text(
                    c.$1,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                    ),
                  ),
                  subtitle: Text(c.$2),
                  trailing: IconButton(
                    tooltip: 'Copy number',
                    onPressed: () => _copyNumber(context, c.$1, c.$2),
                    icon: const Icon(Icons.copy_rounded),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What to Tell the Operator',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Text('• Your exact address and nearest landmark.'),
                  const SizedBox(height: 4),
                  const Text('• What is burning (house, vehicle, electrical, kitchen).'),
                  const SizedBox(height: 4),
                  const Text('• Whether anyone is trapped or injured.'),
                  const SizedBox(height: 4),
                  const Text('• Stay on the line until the operator tells you to hang up.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
