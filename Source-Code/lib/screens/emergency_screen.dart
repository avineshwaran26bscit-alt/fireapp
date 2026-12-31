import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';
import 'emergency_contacts_screen.dart';
import 'evacuation_guide_screen.dart';
import 'preparedness_guide_screen.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Response')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            color: AppTheme.fireRed.withValues(alpha: 0.1),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.phone_in_talk_outlined, color: AppTheme.fireRed, size: 28),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Call Emergency Services First',
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Never delay calling for help. Common fire numbers: 911 (US/Canada), 112 (EU/Global), 999 (UK), 101 (India), 000 (Australia).',
                          style: TextStyle(height: 1.35),
                        ),
                      ],
                    ),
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
                  builder: (_) => const EvacuationGuideScreen(),
                ),
              ),
              icon: const Icon(Icons.directions_run_rounded),
              label: const Text('When to Evacuate & Precautions'),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const PreparednessGuideScreen(),
                ),
              ),
              icon: const Icon(Icons.inventory_2_outlined),
              label: const Text('Before a Fire: Preparedness Guide'),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const EmergencyContactsScreen(),
                ),
              ),
              icon: const Icon(Icons.call_rounded),
              label: const Text('Emergency Contacts (101 / 112)'),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'When a Fire Occurs: Step-by-Step',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          const _ActionStepCard(
            number: '1',
            title: 'Raise the Alarm',
            description:
                'Shout "FIRE!" to alert everyone nearby and activate the nearest fire alarm pull station immediately.',
            icon: Icons.campaign_rounded,
            color: AppTheme.fireRed,
          ),
          const SizedBox(height: 8),
          const _ActionStepCard(
            number: '2',
            title: 'Evacuate Safely',
            description:
                'Leave via the nearest clear exit using stairs (never elevators). Stay low under smoke, close doors behind you, and head to the outdoor assembly point.',
            icon: Icons.directions_run_rounded,
            color: AppTheme.darkNavy,
          ),
          const SizedBox(height: 8),
          const _ActionStepCard(
            number: '3',
            title: 'Contact Emergency Services',
            description:
                'Once outside and safe, call 911 / 112 / 101. Give your exact address, what is burning, and whether anyone is still inside. Stay on the line until told to hang up.',
            icon: Icons.phone_in_talk_rounded,
            color: AppTheme.fireRedDark,
          ),
          const SizedBox(height: 18),
          ...FireWiseData.emergencyProtocols.map(
            (protocol) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: protocol.color.withValues(alpha: 0.14),
                            foregroundColor: protocol.color,
                            child: Icon(protocol.icon),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  protocol.title,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                                Text(
                                  protocol.subtitle,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...protocol.steps.asMap().entries.map(
                            (entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 22,
                                    height: 22,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: protocol.color.withValues(alpha: 0.14),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      '${entry.key + 1}',
                                      style: TextStyle(
                                        color: protocol.color,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      entry.value,
                                      style: const TextStyle(height: 1.35),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                    ],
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

class _ActionStepCard extends StatelessWidget {
  const _ActionStepCard({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String number;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color,
              foregroundColor: AppTheme.pureWhite,
              child: Text(
                number,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 18, color: color),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 13, height: 1.38),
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
