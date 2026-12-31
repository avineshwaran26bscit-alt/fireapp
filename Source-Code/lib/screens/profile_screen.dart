import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.name,
    required this.email,
    required this.bestQuizScore,
    required this.completedChecklist,
    required this.totalChecklist,
    required this.onLogout,
  });

  final String name;
  final String email;
  final int bestQuizScore;
  final int completedChecklist;
  final int totalChecklist;
  final VoidCallback onLogout;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _lessonsKey = 'fire_wise_learning_lessons';
  static const _totalLessons = 12;

  int _completedLessons = 0;

  @override
  void initState() {
    super.initState();
    _loadLessons();
  }

  Future<void> _loadLessons() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_lessonsKey) ?? const [];
    if (!mounted) return;
    setState(() => _completedLessons = saved.length);
  }

  @override
  Widget build(BuildContext context) {
    final totalQuiz = FireWiseData.quizQuestions.length;
    final quizProgress = totalQuiz == 0 ? 0.0 : widget.bestQuizScore / totalQuiz;
    final lessonProgress =
        _totalLessons == 0 ? 0.0 : _completedLessons / _totalLessons;
    final checklistProgress = widget.totalChecklist == 0
        ? 0.0
        : widget.completedChecklist / widget.totalChecklist;

    final initials = widget.name.trim().isEmpty
        ? 'FW'
        : widget.name
            .trim()
            .split(RegExp(r'\s+'))
            .take(2)
            .map((p) => p[0].toUpperCase())
            .join();

    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.darkNavy,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppTheme.fireRed,
                  foregroundColor: AppTheme.pureWhite,
                  child: Text(
                    initials,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name.isEmpty ? 'FireWise User' : widget.name,
                        style: const TextStyle(
                          color: AppTheme.pureWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.email.isEmpty ? 'Signed in locally' : widget.email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Your Scores & Progress',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          _ProgressCard(
            title: 'Quiz Best Score',
            value: '${widget.bestQuizScore} / $totalQuiz',
            progress: quizProgress,
            color: AppTheme.fireRed,
            icon: Icons.quiz_rounded,
          ),
          const SizedBox(height: 10),
          _ProgressCard(
            title: 'Learning Modules',
            value: '$_completedLessons / $_totalLessons lessons',
            progress: lessonProgress,
            color: AppTheme.darkNavy,
            icon: Icons.auto_stories_rounded,
          ),
          const SizedBox(height: 10),
          _ProgressCard(
            title: 'Home Safety Checklist',
            value: '${widget.completedChecklist} / ${widget.totalChecklist} items',
            progress: checklistProgress,
            color: AppTheme.safeGreen,
            icon: Icons.checklist_rounded,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onLogout();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.fireRed,
                side: const BorderSide(color: AppTheme.fireRed),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.logout_rounded),
              label: const Text(
                'Sign Out',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.title,
    required this.value,
    required this.progress,
    required this.color,
    required this.icon,
  });

  final String title;
  final String value;
  final double progress;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}
