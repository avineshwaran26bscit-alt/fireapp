import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';

class ProgressDashboardScreen extends StatefulWidget {
  const ProgressDashboardScreen({
    super.key,
    required this.bestQuizScore,
    required this.homeChecklistDone,
    required this.homeChecklistTotal,
  });

  final int bestQuizScore;
  final int homeChecklistDone;
  final int homeChecklistTotal;

  @override
  State<ProgressDashboardScreen> createState() =>
      _ProgressDashboardScreenState();
}

class _ProgressDashboardScreenState extends State<ProgressDashboardScreen> {
  static const _lessonsKey = 'fire_wise_learning_lessons';
  static const _kitKey = 'fire_wise_emergency_kit';
  static const _inspectionKey = 'fire_wise_safety_inspection';

  static const _totalLessons = 12;
  static const _totalKit = 9;
  static const _totalInspection = 12;

  int _doneLessons = 0;
  int _doneKit = 0;
  int _doneInspection = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _doneLessons = (prefs.getStringList(_lessonsKey) ?? const []).length;
      _doneKit = (prefs.getStringList(_kitKey) ?? const []).length;
      _doneInspection =
          (prefs.getStringList(_inspectionKey) ?? const []).length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalQuiz = FireWiseData.quizQuestions.length;
    final totalAll = _totalLessons +
        totalQuiz +
        widget.homeChecklistTotal +
        _totalKit +
        _totalInspection;
    final doneAll = _doneLessons +
        widget.bestQuizScore +
        widget.homeChecklistDone +
        _doneKit +
        _doneInspection;
    final overall = totalAll == 0 ? 0.0 : doneAll / totalAll;

    return Scaffold(
      appBar: AppBar(title: const Text('Progress Dashboard')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.darkNavy,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Overall Readiness',
                      style: TextStyle(
                        color: AppTheme.pureWhite,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${(overall * 100).round()}%',
                      style: const TextStyle(
                        color: AppTheme.fireRed,
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: overall.clamp(0.0, 1.0),
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(8),
                  color: AppTheme.fireRed,
                  backgroundColor: Colors.white24,
                ),
                const SizedBox(height: 8),
                Text(
                  '$doneAll of $totalAll total milestones completed.',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _MetricCard(
            title: 'Completed Lessons',
            subtitle: 'Beginner, Intermediate & Advanced tracks',
            value: '$_doneLessons / $_totalLessons',
            progress: _doneLessons / _totalLessons,
            color: AppTheme.darkNavy,
            icon: Icons.auto_stories_rounded,
          ),
          const SizedBox(height: 10),
          _MetricCard(
            title: 'Quiz Results (Best Score)',
            subtitle: 'Fire safety awareness multiple-choice quiz',
            value: '${widget.bestQuizScore} / $totalQuiz',
            progress: totalQuiz == 0 ? 0.0 : widget.bestQuizScore / totalQuiz,
            color: AppTheme.fireRed,
            icon: Icons.quiz_rounded,
          ),
          const SizedBox(height: 10),
          _MetricCard(
            title: 'Home Safety Checklist',
            subtitle: 'Everyday fire prevention habits',
            value: '${widget.homeChecklistDone} / ${widget.homeChecklistTotal}',
            progress: widget.homeChecklistTotal == 0
                ? 0.0
                : widget.homeChecklistDone / widget.homeChecklistTotal,
            color: AppTheme.safeGreen,
            icon: Icons.home_rounded,
          ),
          const SizedBox(height: 10),
          _MetricCard(
            title: 'Emergency Kit Checklist',
            subtitle: 'Flashlight, water, first-aid & documents',
            value: '$_doneKit / $_totalKit',
            progress: _doneKit / _totalKit,
            color: AppTheme.amber,
            icon: Icons.medical_services_rounded,
          ),
          const SizedBox(height: 10),
          _MetricCard(
            title: 'Safety Inspection Checklist',
            subtitle: 'Alarms, exits, extinguishers & routes',
            value: '$_doneInspection / $_totalInspection',
            progress: _doneInspection / _totalInspection,
            color: AppTheme.darkNavy,
            icon: Icons.fact_check_rounded,
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.progress,
    required this.color,
    required this.icon,
  });

  final String title;
  final String subtitle;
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
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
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
