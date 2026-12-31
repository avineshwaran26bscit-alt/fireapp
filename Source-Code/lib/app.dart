import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/fire_wise_data.dart';
import 'screens/emergency_screen.dart';
import 'screens/extinguishers_screen.dart';
import 'screens/home_screen.dart';
import 'screens/prevention_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class FireWiseApp extends StatefulWidget {
  const FireWiseApp({super.key});

  @override
  State<FireWiseApp> createState() => _FireWiseAppState();
}

class _FireWiseAppState extends State<FireWiseApp> {
  static const _checklistKey = 'fire_wise_checklist';
  static const _bestScoreKey = 'fire_wise_best_score';

  bool _showWelcome = true;
  int _selectedIndex = 0;
  Set<String> _checkedIds = {};
  int _bestQuizScore = 0;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final savedChecklist = prefs.getStringList(_checklistKey) ?? const [];
    final savedBest = prefs.getInt(_bestScoreKey) ?? 0;
    if (!mounted) return;
    setState(() {
      _checkedIds = savedChecklist.toSet();
      _bestQuizScore = savedBest;
    });
  }

  Future<void> _toggleChecklistItem(String id) async {
    final updated = Set<String>.from(_checkedIds);
    if (!updated.add(id)) {
      updated.remove(id);
    }
    setState(() => _checkedIds = updated);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_checklistKey, updated.toList());
  }

  Future<void> _onQuizCompleted(int score) async {
    if (score <= _bestQuizScore) return;
    setState(() => _bestQuizScore = score);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, score);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onNavigate: (index) => setState(() => _selectedIndex = index),
        completedChecklistCount: _checkedIds.length,
        totalChecklistCount: FireWiseData.preventionChecklist.length,
        bestQuizScore: _bestQuizScore,
      ),
      const ExtinguishersScreen(),
      PreventionScreen(
        checkedIds: _checkedIds,
        onToggle: _toggleChecklistItem,
      ),
      const EmergencyScreen(),
      QuizScreen(
        bestScore: _bestQuizScore,
        onQuizCompleted: _onQuizCompleted,
      ),
    ];

    return MaterialApp(
      title: 'Fire Wise',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: _showWelcome
          ? WelcomeScreen(
              onGetStarted: () => setState(() => _showWelcome = false),
            )
          : Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.fire_extinguisher_outlined),
              selectedIcon: Icon(Icons.fire_extinguisher),
              label: 'Extinguish',
            ),
            NavigationDestination(
              icon: Icon(Icons.shield_outlined),
              selectedIcon: Icon(Icons.shield),
              label: 'Prevent',
            ),
            NavigationDestination(
              icon: Icon(Icons.emergency_outlined),
              selectedIcon: Icon(Icons.emergency),
              label: 'Emergency',
            ),
            NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz),
              label: 'Quiz',
            ),
          ],
        ),
      ),
    );
  }
}
