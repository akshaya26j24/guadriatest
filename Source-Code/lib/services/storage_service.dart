import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SavedAssessmentResult {
  const SavedAssessmentResult({
    required this.score,
    required this.total,
    required this.savedAt,
  });

  final int score;
  final int total;
  final DateTime savedAt;

  int get percent => total == 0 ? 0 : ((score / total) * 100).round();

  Map<String, dynamic> toJson() => {
        'score': score,
        'total': total,
        'savedAt': savedAt.toIso8601String(),
      };

  factory SavedAssessmentResult.fromJson(Map<String, dynamic> json) {
    return SavedAssessmentResult(
      score: json['score'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      savedAt: DateTime.tryParse(json['savedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}

class StorageService {
  static const checklistKey = 'guardia_interactive_checklist_v1';
  static const followUpDoneKey = 'guardia_followup_done_v1';
  static const assessmentHistoryKey = 'guardia_assessment_history_v1';

  Future<Set<String>> loadChecklist() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(checklistKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      return Set<String>.from(jsonDecode(raw) as List);
    } catch (_) {
      return {};
    }
  }

  Future<void> saveChecklist(Set<String> checkedIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(checklistKey, jsonEncode(checkedIds.toList()));
  }

  Future<Set<String>> loadCompletedActions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(followUpDoneKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      return Set<String>.from(jsonDecode(raw) as List);
    } catch (_) {
      return {};
    }
  }

  Future<void> saveCompletedActions(Set<String> completedIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(followUpDoneKey, jsonEncode(completedIds.toList()));
  }

  Future<List<SavedAssessmentResult>> loadAssessmentHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(assessmentHistoryKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => SavedAssessmentResult.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveAssessmentResult({
    required int score,
    required int total,
  }) async {
    final history = await loadAssessmentHistory();
    history.insert(
      0,
      SavedAssessmentResult(
        score: score,
        total: total,
        savedAt: DateTime.now(),
      ),
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      assessmentHistoryKey,
      jsonEncode(history.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(checklistKey);
    await prefs.remove(followUpDoneKey);
    await prefs.remove(assessmentHistoryKey);
  }
}
