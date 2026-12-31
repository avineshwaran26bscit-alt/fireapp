import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'campaign_screen.dart';
import 'electrical_safety_screen.dart';
import 'emergency_contacts_screen.dart';
import 'emergency_kit_screen.dart';
import 'evacuation_guide_screen.dart';
import 'extinguisher_parts_screen.dart';
import 'fire_classes_screen.dart';
import 'fire_hazards_screen.dart';
import 'inspection_guide_screen.dart';
import 'kitchen_safety_screen.dart';
import 'learning_modules_screen.dart';
import 'pass_method_screen.dart';
import 'preparedness_guide_screen.dart';
import 'reminders_screen.dart';
import 'safety_inspection_screen.dart';
import 'video_learning_screen.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final guides = <(String, String, IconData, Color, Widget)>[
      (
        'Fire Classes & Compatibility',
        'Learn Classes A–K and which extinguisher is safe for each.',
        Icons.table_chart_outlined,
        AppTheme.darkNavy,
        const FireClassesScreen(),
      ),
      (
        'Extinguisher Parts Diagram',
        'Labeled diagram of levers, pin, gauge, hose, and tank.',
        Icons.architecture_rounded,
        AppTheme.fireRed,
        const ExtinguisherPartsScreen(),
      ),
      (
        'P.A.S.S. Method Guide',
        'Illustrated Pull, Aim, Squeeze, and Sweep steps with safety warning.',
        Icons.pan_tool_alt_rounded,
        AppTheme.darkNavy,
        const PassMethodScreen(),
      ),
      (
        'Fire Hazard Awareness',
        'Identify common fire risks in homes and public places.',
        Icons.warning_amber_rounded,
        AppTheme.fireRedDark,
        const FireHazardsScreen(),
      ),
      (
        'Electrical Fire Prevention',
        'Warning signs, outlet safety, and Class C response steps.',
        Icons.bolt_rounded,
        AppTheme.amber,
        const ElectricalSafetyScreen(),
      ),
      (
        'Kitchen Fire Safety',
        'Prevent grease fires and safely handle pan emergencies.',
        Icons.soup_kitchen_rounded,
        AppTheme.fireRed,
        const KitchenSafetyScreen(),
      ),
      (
        'Precautions & Evacuation',
        'Know when to evacuate immediately instead of fighting a fire.',
        Icons.directions_run_rounded,
        AppTheme.fireRed,
        const EvacuationGuideScreen(),
      ),
      (
        'Emergency Preparedness Guide',
        'Escape plans, go-bag kits, contacts, and smoke alarms.',
        Icons.shield_rounded,
        AppTheme.darkNavy,
        const PreparednessGuideScreen(),
      ),
      (
        'Emergency Kit Checklist',
        'Pack flashlight, water, first-aid supplies, and essential docs.',
        Icons.medical_services_rounded,
        AppTheme.safeGreen,
        const EmergencyKitScreen(),
      ),
      (
        'Safety Inspection Checklist',
        'Check fire alarms, exits, extinguisher access, and routes.',
        Icons.fact_check_rounded,
        AppTheme.darkNavy,
        const SafetyInspectionScreen(),
      ),
      (
        'Extinguisher Inspection Guide',
        'How to check labels, pressure gauges, expiry dates & tags.',
        Icons.speed_rounded,
        AppTheme.safeGreen,
        const InspectionGuideScreen(),
      ),
      (
        'Learning Modules (3 Levels)',
        'Beginner, Intermediate, and Advanced fire safety lessons.',
        Icons.auto_stories_rounded,
        AppTheme.fireRed,
        const LearningModulesScreen(),
      ),
      (
        'Video Learning Library',
        'Fire prevention and extinguisher safety video lessons.',
        Icons.play_circle_fill_rounded,
        AppTheme.darkNavy,
        const VideoLearningScreen(),
      ),
      (
        'Emergency Contacts (India)',
        'Quick access to Fire (101), National (112), Ambulance (108), and Police (100).',
        Icons.call_rounded,
        AppTheme.fireRed,
        const EmergencyContactsScreen(),
      ),
      (
        'Safety Reminders',
        'Manage recurring reminders for inspections, alarms, and drills.',
        Icons.notifications_active_rounded,
        AppTheme.darkNavy,
        const RemindersScreen(),
      ),
      (
        'Awareness Campaign',
        'Take the FireWise pledge and share community safety slogans.',
        Icons.campaign_rounded,
        AppTheme.fireRed,
        const CampaignScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('FireWise Complete Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.darkNavy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.menu_book_rounded, color: AppTheme.fireRed, size: 30),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'All FireWise educational guides, diagrams, checklists, and emergency resources in one place.',
                        style: TextStyle(color: AppTheme.pureWhite, height: 1.35),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.offline_pin_rounded,
                            color: AppTheme.safeGreen,
                            size: 16,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Available 100% offline — no internet required',
                            style: TextStyle(
                              color: AppTheme.safeGreen,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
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
                    'Essential Fire Safety Instructions',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 10),
                  const _InstructionRow(
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.safeGreen,
                    text: 'Install smoke alarms on every floor and test them once a month.',
                  ),
                  const _InstructionRow(
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.safeGreen,
                    text: 'Keep exits, hallways, and stairwells clear and unlocked at all times.',
                  ),
                  const _InstructionRow(
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.safeGreen,
                    text: 'Stay low under smoke and close doors behind you while evacuating.',
                  ),
                  const _InstructionRow(
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.safeGreen,
                    text: 'Evacuate first, then call 101 (Fire) or 112 (Emergency) from outside.',
                  ),
                  const Divider(height: 16),
                  const _InstructionRow(
                    icon: Icons.cancel_rounded,
                    color: AppTheme.fireRed,
                    text: 'Never pour water on electrical or cooking oil/grease fires.',
                  ),
                  const _InstructionRow(
                    icon: Icons.cancel_rounded,
                    color: AppTheme.fireRed,
                    text: 'Never use elevators or re-enter a burning building.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...guides.map(
            (g) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: g.$4,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(g.$3, color: AppTheme.pureWhite, size: 22),
                  ),
                  title: Text(
                    g.$1,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(g.$2),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => g.$5),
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

class _InstructionRow extends StatelessWidget {
  const _InstructionRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, height: 1.35),
            ),
          ),
        ],
      ),
    );
  }
}
