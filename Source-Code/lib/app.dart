import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_locale.dart';
import 'models/fire_wise_data.dart';
import 'screens/emergency_screen.dart';
import 'screens/extinguishers_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/prevention_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/register_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';

enum _AuthStage { welcome, login, register, authenticated }

class FireWiseApp extends StatefulWidget {
  const FireWiseApp({super.key});

  @override
  State<FireWiseApp> createState() => _FireWiseAppState();
}

class _FireWiseAppState extends State<FireWiseApp> {
  static const _checklistKey = 'fire_wise_checklist';
  static const _bestScoreKey = 'fire_wise_best_score';

  final AuthService _authService = AuthService();

  _AuthStage _stage = _AuthStage.welcome;
  int _selectedIndex = 0;
  Set<String> _checkedIds = {};
  int _bestQuizScore = 0;
  String _userName = '';
  String _userEmail = '';

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    await AppLocale.instance.load();
    final prefs = await SharedPreferences.getInstance();
    final savedChecklist = prefs.getStringList(_checklistKey) ?? const [];
    final savedBest = prefs.getInt(_bestScoreKey) ?? 0;
    final user = await _authService.currentUser();
    if (!mounted) return;
    setState(() {
      _checkedIds = savedChecklist.toSet();
      _bestQuizScore = savedBest;
      if (user.email != null) {
        _userEmail = user.email!;
        _userName = user.name ?? 'FireWise User';
        _stage = _AuthStage.authenticated;
      }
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

  void _onAuthenticated(String email, String name) {
    setState(() {
      _userEmail = email;
      _userName = name;
      _stage = _AuthStage.authenticated;
    });
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    setState(() {
      _userEmail = '';
      _userName = '';
      _stage = _AuthStage.login;
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onNavigate: (index) => setState(() => _selectedIndex = index),
        completedChecklistCount: _checkedIds.length,
        totalChecklistCount: FireWiseData.preventionChecklist.length,
        bestQuizScore: _bestQuizScore,
        userName: _userName,
        userEmail: _userEmail,
        onLogout: _logout,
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

    final locale = AppLocale.instance;

    return AnimatedBuilder(
      animation: locale,
      builder: (context, _) {
        final Widget homeWidget = switch (_stage) {
          _AuthStage.welcome => WelcomeScreen(
              onGetStarted: () => setState(() => _stage = _AuthStage.login),
            ),
          _AuthStage.login => LoginScreen(
              authService: _authService,
              onAuthenticated: _onAuthenticated,
              onGoToRegister: () => setState(() => _stage = _AuthStage.register),
            ),
          _AuthStage.register => RegisterScreen(
              authService: _authService,
              onAuthenticated: _onAuthenticated,
              onGoToLogin: () => setState(() => _stage = _AuthStage.login),
            ),
          _AuthStage.authenticated => Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home_rounded),
                    label: locale.tr('nav_home'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.fire_extinguisher_outlined),
                    selectedIcon: const Icon(Icons.fire_extinguisher_rounded),
                    label: locale.tr('nav_extinguish'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.shield_outlined),
                    selectedIcon: const Icon(Icons.shield_rounded),
                    label: locale.tr('nav_prevent'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.emergency_outlined),
                    selectedIcon: const Icon(Icons.emergency_rounded),
                    label: locale.tr('nav_emergency'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.quiz_outlined),
                    selectedIcon: const Icon(Icons.quiz_rounded),
                    label: locale.tr('nav_quiz'),
                  ),
                ],
              ),
            ),
        };

        return MaterialApp(
          title: locale.tr('app_title'),
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          home: homeWidget,
        );
      },
    );
  }
}
