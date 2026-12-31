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
    final scheme = Theme.of(context).colorScheme;
    final checklistProgress = totalChecklistCount == 0
        ? 0.0
        : completedChecklistCount / totalChecklistCount;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.local_fire_department,
                  color: scheme.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fire Wise',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    Text(
                      'Learn. Prevent. Respond safely.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            color: AppTheme.seed,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'In an Emergency',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Evacuate first, stay low under smoke, and call your local fire emergency number (e.g. 911 / 112 / 101).',
                    style: TextStyle(color: Colors.white, height: 1.35),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.tonalIcon(
                    onPressed: () => onNavigate(3),
                    icon: const Icon(Icons.health_and_safety_outlined),
                    label: const Text('Open Emergency Playbook'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Safety Checklist',
                  value: '$completedChecklistCount/$totalChecklistCount',
                  subtitle: '${(checklistProgress * 100).round()}% ready',
                  icon: Icons.checklist_rounded,
                  color: AppTheme.safeGreen,
                  onTap: () => onNavigate(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: 'Quiz Best Score',
                  value: '$bestQuizScore/${FireWiseData.quizQuestions.length}',
                  subtitle: 'Test knowledge',
                  icon: Icons.quiz_outlined,
                  color: AppTheme.amber,
                  onTap: () => onNavigate(4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Learning Modules',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.fire_extinguisher_outlined,
            color: AppTheme.seed,
            title: 'Extinguishers & Fire Classes',
            subtitle: 'Master Class A–K fires and the P.A.S.S. technique',
            onTap: () => onNavigate(1),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.shield_outlined,
            color: AppTheme.safeGreen,
            title: 'Fire Prevention',
            subtitle: 'Home safety checklist and everyday hazard tips',
            onTap: () => onNavigate(2),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.emergency_outlined,
            color: AppTheme.ember,
            title: 'Emergency Response',
            subtitle: 'R.A.C.E. protocol, Stop Drop & Roll, evacuation rules',
            onTap: () => onNavigate(3),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.school_outlined,
            color: AppTheme.amber,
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
    required this.color,
    required this.onTap,
  });

  final String label;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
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
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 10),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge,
              ),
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
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.14),
          foregroundColor: color,
          child: Icon(icon),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
