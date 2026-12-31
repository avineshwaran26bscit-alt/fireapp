import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigate,
    required this.completedChecklistCount,
    required this.totalChecklistCount,
    required this.bestQuizScore,
  });

  final ValueChanged<int> onNavigate;
  final int completedChecklistCount;
  final int totalChecklistCount;
  final int bestQuizScore;

  @override
  Widget build(BuildContext context) {
    final checklistProgress = totalChecklistCount == 0
        ? 0.0
        : completedChecklistCount / totalChecklistCount;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          // Dark Navy Brand Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.navyElevated : AppTheme.darkNavy,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.fireRed,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.local_fire_department_rounded,
                        color: AppTheme.pureWhite,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Fire Wise',
                            style: TextStyle(
                              color: AppTheme.pureWhite,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          Text(
                            'Prevent • Prepare • Respond',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.fireRed.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.fireRed.withValues(alpha: 0.5),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          color: AppTheme.pureWhite, size: 24),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Emergency? Evacuate first, stay low under smoke, and call 911 / 112 / 101.',
                          style: TextStyle(
                            color: AppTheme.pureWhite,
                            fontSize: 13,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => onNavigate(3),
                    icon: const Icon(Icons.emergency_rounded),
                    label: const Text('Open Emergency Playbook'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Readiness Stats Row
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Safety Checklist',
                  value: '$completedChecklistCount/$totalChecklistCount',
                  subtitle: '${(checklistProgress * 100).round()}% ready',
                  icon: Icons.checklist_rounded,
                  iconBg: AppTheme.darkNavy,
                  iconColor: AppTheme.pureWhite,
                  onTap: () => onNavigate(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: 'Quiz Best Score',
                  value: '$bestQuizScore/${FireWiseData.quizQuestions.length}',
                  subtitle: 'Test knowledge',
                  icon: Icons.quiz_rounded,
                  iconBg: AppTheme.fireRed,
                  iconColor: AppTheme.pureWhite,
                  onTap: () => onNavigate(4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Safety Modules',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.fire_extinguisher_rounded,
            iconBg: AppTheme.fireRed,
            title: 'Extinguishers & Fire Classes',
            subtitle: 'Master Class A–K fires and the P.A.S.S. technique',
            onTap: () => onNavigate(1),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.shield_rounded,
            iconBg: AppTheme.darkNavy,
            title: 'Fire Prevention',
            subtitle: 'Home safety checklist and everyday hazard tips',
            onTap: () => onNavigate(2),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.health_and_safety_rounded,
            iconBg: AppTheme.fireRedDark,
            title: 'Emergency Response',
            subtitle: 'R.A.C.E. protocol, Stop Drop & Roll, evacuation rules',
            onTap: () => onNavigate(3),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.school_rounded,
            iconBg: AppTheme.darkNavy,
            title: 'Fire Safety Quiz',
            subtitle: '5 quick questions with instant explanations',
            onTap: () => onNavigate(4),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });

  final String label;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(height: 12),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 2),
              Text(label, style: Theme.of(context).textTheme.labelLarge),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModuleTile extends StatelessWidget {
  const _ModuleTile({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: AppTheme.pureWhite, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
