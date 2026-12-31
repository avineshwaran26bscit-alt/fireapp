import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocale extends ChangeNotifier {
  AppLocale._();

  static final AppLocale instance = AppLocale._();
  static const _prefKey = 'fire_wise_language_code';

  String _code = 'en';

  String get code => _code;
  bool get isTamil => _code == 'ta';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _code = prefs.getString(_prefKey) ?? 'en';
    notifyListeners();
  }

  Future<void> toggle() async {
    _code = _code == 'en' ? 'ta' : 'en';
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, _code);
  }

  String tr(String key) {
    final map = isTamil ? _ta : _en;
    return map[key] ?? _en[key] ?? key;
  }

  static const _en = <String, String>{
    'app_title': 'FireWise',
    'dashboard_title': 'FireWise Dashboard',
    'dashboard_sub': 'Awareness • Guide • Tips • Quiz',
    'emergency_banner':
        'Emergency? Evacuate first, stay low under smoke, and call 101 / 112.',
    'open_emergency': 'Open Emergency Tips',
    'nav_home': 'Home',
    'nav_extinguish': 'Extinguish',
    'nav_prevent': 'Prevent',
    'nav_emergency': 'Emergency',
    'nav_quiz': 'Quiz',
    'safety_progress': 'Safety Progress',
    'quiz_best': 'Quiz Best Score',
    'test_knowledge': 'Test knowledge',
    'fire_awareness': 'Fire Safety Awareness',
    'explore_modules': 'Explore Modules',
    'lang_chip': 'தமிழ்',
  };

  static const _ta = <String, String>{
    'app_title': 'FireWise',
    'dashboard_title': 'FireWise முகப்பு',
    'dashboard_sub': 'விழிப்புணர்வு • வழிகாட்டி • குறிப்புகள் • வினாடி வினா',
    'emergency_banner':
        'அவசரநிலையா? முதலில் வெளியேறுங்கள், புகையின் கீழ் தாழ்ந்து செல்லுங்கள், 101 / 112 ஐ அழைக்கவும்.',
    'open_emergency': 'அவசர குறிப்புகளைத் திறக்கவும்',
    'nav_home': 'முகப்பு',
    'nav_extinguish': 'அணைப்பான்',
    'nav_prevent': 'தடுப்பு',
    'nav_emergency': 'அவசரம்',
    'nav_quiz': 'வினாடி வினா',
    'safety_progress': 'பாதுகாப்பு முன்னேற்றம்',
    'quiz_best': 'சிறந்த மதிப்பெண்',
    'test_knowledge': 'அறிவைச் சோதிக்கவும்',
    'fire_awareness': 'தீ பாதுகாப்பு விழிப்புணர்வு',
    'explore_modules': 'பகுதிகளைப் பார்க்கவும்',
    'lang_chip': 'EN',
  };
}
