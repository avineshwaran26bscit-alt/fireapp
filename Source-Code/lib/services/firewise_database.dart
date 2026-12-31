import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Per-user persisted record stored in the local FireWise document database.
class UserDataRecord {
  UserDataRecord({
    required this.email,
    required this.name,
    required this.passwordHash,
    this.bestQuizScore = 0,
    List<int>? quizHistory,
    Set<String>? completedLessons,
    Set<String>? homeChecklist,
    Set<String>? emergencyKitChecklist,
    Set<String>? inspectionChecklist,
  })  : quizHistory = quizHistory ?? [],
        completedLessons = completedLessons ?? {},
        homeChecklist = homeChecklist ?? {},
        emergencyKitChecklist = emergencyKitChecklist ?? {},
        inspectionChecklist = inspectionChecklist ?? {};

  final String email;
  final String name;
  final String passwordHash;
  int bestQuizScore;
  final List<int> quizHistory;
  final Set<String> completedLessons;
  final Set<String> homeChecklist;
  final Set<String> emergencyKitChecklist;
  final Set<String> inspectionChecklist;

  Map<String, dynamic> toJson() => {
        'email': email,
        'name': name,
        'passwordHash': passwordHash,
        'bestQuizScore': bestQuizScore,
        'quizHistory': quizHistory,
        'completedLessons': completedLessons.toList(),
        'homeChecklist': homeChecklist.toList(),
        'emergencyKitChecklist': emergencyKitChecklist.toList(),
        'inspectionChecklist': inspectionChecklist.toList(),
      };

  factory UserDataRecord.fromJson(Map<String, dynamic> json) => UserDataRecord(
        email: json['email'] as String,
        name: json['name'] as String? ?? 'FireWise User',
        passwordHash: json['passwordHash'] as String,
        bestQuizScore: json['bestQuizScore'] as int? ?? 0,
        quizHistory: (json['quizHistory'] as List<dynamic>? ?? const [])
            .map((e) => e as int)
            .toList(),
        completedLessons:
            (json['completedLessons'] as List<dynamic>? ?? const [])
                .map((e) => e as String)
                .toSet(),
        homeChecklist: (json['homeChecklist'] as List<dynamic>? ?? const [])
            .map((e) => e as String)
            .toSet(),
        emergencyKitChecklist:
            (json['emergencyKitChecklist'] as List<dynamic>? ?? const [])
                .map((e) => e as String)
                .toSet(),
        inspectionChecklist:
            (json['inspectionChecklist'] as List<dynamic>? ?? const [])
                .map((e) => e as String)
                .toSet(),
      );
}

/// Centralized local database repository for FireWise.
///
/// Stores isolated per-user records (account credentials, quiz scores,
/// learning progress, and all checklists) in a structured JSON store backed
/// by [SharedPreferences]. Swap this implementation with SQLite/Drift,
/// Firebase, or Supabase without changing UI screens.
class FireWiseDatabase {
  FireWiseDatabase._();

  static final FireWiseDatabase instance = FireWiseDatabase._();

  static const _dbKey = 'fire_wise_database_v1';
  static const _activeUserKey = 'fire_wise_active_user_email';

  Future<Map<String, UserDataRecord>> _readAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_dbKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (email, json) => MapEntry(
        email,
        UserDataRecord.fromJson(Map<String, dynamic>.from(json as Map)),
      ),
    );
  }

  Future<void> _writeAll(Map<String, UserDataRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      records.map((email, record) => MapEntry(email, record.toJson())),
    );
    await prefs.setString(_dbKey, encoded);
  }

  Future<String?> getActiveUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_activeUserKey);
  }

  Future<void> setActiveUserEmail(String? email) async {
    final prefs = await SharedPreferences.getInstance();
    if (email == null) {
      await prefs.remove(_activeUserKey);
    } else {
      await prefs.setString(_activeUserKey, email.trim().toLowerCase());
    }
  }

  Future<UserDataRecord?> getUser(String email) async {
    final all = await _readAll();
    return all[email.trim().toLowerCase()];
  }

  Future<void> upsertUser(UserDataRecord record) async {
    final all = await _readAll();
    all[record.email.trim().toLowerCase()] = record;
    await _writeAll(all);
  }

  Future<void> recordQuizScore(String email, int score) async {
    final all = await _readAll();
    final key = email.trim().toLowerCase();
    final record = all[key];
    if (record == null) return;
    record.quizHistory.add(score);
    if (score > record.bestQuizScore) {
      record.bestQuizScore = score;
    }
    await _writeAll(all);
  }

  Future<void> updateLessons(String email, Set<String> lessonIds) async {
    final all = await _readAll();
    final record = all[email.trim().toLowerCase()];
    if (record == null) return;
    record.completedLessons
      ..clear()
      ..addAll(lessonIds);
    await _writeAll(all);
  }

  Future<void> updateChecklist(
    String email, {
    Set<String>? home,
    Set<String>? emergencyKit,
    Set<String>? inspection,
  }) async {
    final all = await _readAll();
    final record = all[email.trim().toLowerCase()];
    if (record == null) return;
    if (home != null) {
      record.homeChecklist
        ..clear()
        ..addAll(home);
    }
    if (emergencyKit != null) {
      record.emergencyKitChecklist
        ..clear()
        ..addAll(emergencyKit);
    }
    if (inspection != null) {
      record.inspectionChecklist
        ..clear()
        ..addAll(inspection);
    }
    await _writeAll(all);
  }
}
