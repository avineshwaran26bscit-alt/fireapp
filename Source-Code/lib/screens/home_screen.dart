import 'package:material_ui/material_ui.dart';

import '../core/app_locale.dart';
import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';
import 'electrical_safety_screen.dart';
import 'fire_hazards_screen.dart';
import 'guide_screen.dart';
import 'learning_modules_screen.dart';
import 'profile_screen.dart';
import 'progress_dashboard_screen.dart';
import 'reminders_screen.dart';
import 'video_learning_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigate,
    required this.completedChecklistCount,
    required this.totalChecklistCount,
    required this.bestQuizScore,
    required this.userName,
    required this.userEmail,
    required this.onLogout,
  });

  final ValueChanged<int> onNavigate;
  final int completedChecklistCount;
  final int totalChecklistCount;
  final int bestQuizScore;
  final String userName;
  final String userEmail;
  final VoidCallback onLogout;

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
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocale.instance.tr('dashboard_title'),
                            style: const TextStyle(
                              color: AppTheme.pureWhite,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          Text(
                            AppLocale.instance.tr('dashboard_sub'),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ActionChip(
                      backgroundColor: AppTheme.navyElevated,
                      side: const BorderSide(color: Colors.white24),
                      label: Text(
                        AppLocale.instance.tr('lang_chip'),
                        style: const TextStyle(
                          color: AppTheme.pureWhite,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                      onPressed: () => AppLocale.instance.toggle(),
                    ),
                    IconButton(
                      tooltip: 'Profile',
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ProfileScreen(
                            name: userName,
                            email: userEmail,
                            bestQuizScore: bestQuizScore,
                            completedChecklist: completedChecklistCount,
                            totalChecklist: totalChecklistCount,
                            onLogout: onLogout,
                          ),
                        ),
                      ),
                      icon: const Icon(
                        Icons.account_circle_rounded,
                        color: AppTheme.pureWhite,
                        size: 32,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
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
                    label: const Text('Open Emergency Tips'),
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
                  label: 'Safety Progress',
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
          const SizedBox(height: 20),
          // 1. Fire Safety Awareness
          Text(
            'Fire Safety Awareness',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.fireRed.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.campaign_rounded,
                          color: AppTheme.fireRed,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Know the Fire Triangle',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'A fire needs Heat, Fuel, and Oxygen. Removing any one of these three stops a fire immediately.',
                    style: TextStyle(height: 1.4),
                  ),
                  const SizedBox(height: 10),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _AwarenessTag(label: 'Heat', icon: Icons.whatshot_rounded),
                      _AwarenessTag(label: 'Fuel', icon: Icons.local_gas_station_rounded),
                      _AwarenessTag(label: 'Oxygen', icon: Icons.air_rounded),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Quick Access Modules
          Text(
            'Explore Modules',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.fire_extinguisher_rounded,
            iconBg: AppTheme.fireRed,
            title: 'Fire Extinguisher Guide',
            subtitle: 'Master Class A–K fires and the P.A.S.S. technique',
            onTap: () => onNavigate(1),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.health_and_safety_rounded,
            iconBg: AppTheme.fireRedDark,
            title: 'Emergency Tips',
            subtitle: 'R.A.C.E. protocol, Stop Drop & Roll, evacuation rules',
            onTap: () => onNavigate(3),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.shield_rounded,
            iconBg: AppTheme.darkNavy,
            title: 'Home Safety & Prevention',
            subtitle: 'Interactive safety checklist and daily hazard prevention',
            onTap: () => onNavigate(2),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.school_rounded,
            iconBg: AppTheme.darkNavy,
            title: 'Fire Safety Quiz',
            subtitle: 'Test your knowledge with 10 instant-feedback questions',
            onTap: () => onNavigate(4),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.auto_stories_rounded,
            iconBg: AppTheme.fireRed,
            title: 'Structured Learning Modules',
            subtitle: 'Beginner, Intermediate & Advanced fire safety tracks',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const LearningModulesScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.play_circle_fill_rounded,
            iconBg: AppTheme.darkNavy,
            title: 'Video Learning Library',
            subtitle: 'Fire prevention & extinguisher safety video lessons',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const VideoLearningScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.notifications_active_rounded,
            iconBg: AppTheme.fireRed,
            title: 'Safety Reminders',
            subtitle: 'Extinguisher inspections, alarms & preparedness alerts',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const RemindersScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.insights_rounded,
            iconBg: AppTheme.darkNavy,
            title: 'Progress Dashboard',
            subtitle: 'View completed lessons, quiz results & checklists',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ProgressDashboardScreen(
                  bestQuizScore: bestQuizScore,
                  homeChecklistDone: completedChecklistCount,
                  homeChecklistTotal: totalChecklistCount,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.warning_amber_rounded,
            iconBg: AppTheme.fireRedDark,
            title: 'Fire Hazard Awareness',
            subtitle: 'Common fire risks, warning signs & prevention steps',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const FireHazardsScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.bolt_rounded,
            iconBg: AppTheme.amber,
            title: 'Electrical Fire Safety',
            subtitle: 'Outlet safety, warning signs & Class C precautions',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ElectricalSafetyScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _ModuleTile(
            icon: Icons.menu_book_rounded,
            iconBg: AppTheme.darkNavy,
            title: 'Complete FireWise Guide',
            subtitle: 'All guides, diagrams, checklists & contacts in one place',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const GuideScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AwarenessTag extends StatelessWidget {
  const _AwarenessTag({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.darkNavy.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppTheme.fireRed),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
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
