import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';
import 'reminders_screen.dart';

class CampaignScreen extends StatefulWidget {
  const CampaignScreen({super.key});

  @override
  State<CampaignScreen> createState() => _CampaignScreenState();
}

class _CampaignScreenState extends State<CampaignScreen> {
  static const _pledgeKey = 'fire_wise_campaign_pledge';
  bool _pledged = false;

  static const _slogans = <String>[
    'Don’t wait for smoke — test your alarms today!',
    'Know your exits before you need them.',
    'Never pour water on grease or electrical fires.',
    'Stay low, go fast, call 101 or 112 once safe.',
  ];

  static const _activities = <(String, String, IconData)>[
    (
      'Host a 10-Minute Safety Talk',
      'Share the Fire Triangle, P.A.S.S. steps, and emergency numbers with family, students, or coworkers.',
      Icons.record_voice_over_rounded,
    ),
    (
      'Organize an Extinguisher Check Day',
      'Walk through your home, college, or office and verify every pressure gauge is in the green zone.',
      Icons.fire_extinguisher_rounded,
    ),
    (
      'Run a Practice Evacuation Drill',
      'Practice leaving via two different exits and meeting at your designated outdoor assembly point.',
      Icons.directions_run_rounded,
    ),
    (
      'Post Emergency Numbers Clearly',
      'Display 101 (Fire) and 112 (National Emergency) near kitchens, labs, corridors, and reception desks.',
      Icons.phone_in_talk_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadPledge();
  }

  Future<void> _loadPledge() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _pledged = prefs.getBool(_pledgeKey) ?? false);
  }

  Future<void> _togglePledge() async {
    final next = !_pledged;
    setState(() => _pledged = next);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_pledgeKey, next);
  }

  void _copySlogan(String slogan) {
    Clipboard.setData(ClipboardData(text: slogan));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Campaign slogan copied to clipboard!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Awareness Campaign')),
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
                const Row(
                  children: [
                    Icon(Icons.campaign_rounded,
                        color: AppTheme.fireRed, size: 34),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Be FireWise Campaign',
                        style: TextStyle(
                          color: AppTheme.pureWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Spread practical fire safety knowledge in your home, college, office, and community. Every small habit saves lives.',
                  style: TextStyle(color: Colors.white70, height: 1.38),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _togglePledge,
                    style: FilledButton.styleFrom(
                      backgroundColor:
                          _pledged ? AppTheme.safeGreen : AppTheme.fireRed,
                    ),
                    icon: Icon(
                      _pledged ? Icons.verified_rounded : Icons.volunteer_activism_rounded,
                    ),
                    label: Text(
                      _pledged
                          ? 'FireWise Safety Pledge Taken!'
                          : 'Take the FireWise Safety Pledge',
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Awareness Posters',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 170,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                _PosterCard(
                  badge: 'POSTER 1',
                  title: 'Test Alarms\nEvery Month',
                  message: 'A working smoke alarm gives you critical seconds to escape.',
                  color: AppTheme.fireRed,
                  icon: Icons.sensors_rounded,
                ),
                SizedBox(width: 12),
                _PosterCard(
                  badge: 'POSTER 2',
                  title: 'Remember\nP.A.S.S.',
                  message: 'Pull • Aim Low • Squeeze • Sweep side to side.',
                  color: AppTheme.darkNavy,
                  icon: Icons.fire_extinguisher_rounded,
                ),
                SizedBox(width: 12),
                _PosterCard(
                  badge: 'POSTER 3',
                  title: 'Call 101\nor 112',
                  message: 'Evacuate first, then call for help from a safe distance.',
                  color: AppTheme.fireRedDark,
                  icon: Icons.phone_in_talk_rounded,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Shareable Awareness Slogans',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._slogans.map(
            (slogan) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.format_quote_rounded,
                    color: AppTheme.fireRed,
                  ),
                  title: Text(
                    slogan,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: 'Copy slogan',
                    onPressed: () => _copySlogan(slogan),
                    icon: const Icon(Icons.copy_rounded, size: 20),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Community Campaign Ideas',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._activities.map(
            (act) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.darkNavy,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(act.$3, color: AppTheme.pureWhite, size: 22),
                  ),
                  title: Text(
                    act.$1,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(act.$2),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const RemindersScreen()),
              ),
              icon: const Icon(Icons.notifications_active_rounded),
              label: const Text('Open Safety Reminders'),
            ),
          ),
        ],
      ),
    );
  }
}

class _PosterCard extends StatelessWidget {
  const _PosterCard({
    required this.badge,
    required this.title,
    required this.message,
    required this.color,
    required this.icon,
  });

  final String badge;
  final String title;
  final String message;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: AppTheme.pureWhite,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Icon(icon, color: AppTheme.pureWhite, size: 28),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.pureWhite,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
