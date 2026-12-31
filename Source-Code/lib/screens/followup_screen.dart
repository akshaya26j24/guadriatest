import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/risk_analyzer.dart';

class FollowUpScreen extends StatefulWidget {
  const FollowUpScreen({super.key});

  @override
  State<FollowUpScreen> createState() => _FollowUpScreenState();
}

class _FollowUpScreenState extends State<FollowUpScreen> {
  static const _checklistKey = 'guardia_interactive_checklist_v1';
  static const _doneKey = 'guardia_followup_done_v1';

  List<IdentifiedRisk> _risks = [];
  final Set<String> _completedIds = {};
  RiskSeverity? _filter;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final checkedRaw = prefs.getString(_checklistKey);
    final doneRaw = prefs.getString(_doneKey);

    final checked = <String>{};
    if (checkedRaw != null && checkedRaw.isNotEmpty) {
      try {
        checked.addAll(List<String>.from(jsonDecode(checkedRaw) as List));
      } catch (_) {}
    }

    final done = <String>{};
    if (doneRaw != null && doneRaw.isNotEmpty) {
      try {
        done.addAll(List<String>.from(jsonDecode(doneRaw) as List));
      } catch (_) {}
    }

    if (!mounted) return;
    setState(() {
      _risks = RiskAnalyzer.identifyFromChecklist(checked);
      _completedIds
        ..clear()
        ..addAll(done);
    });
  }

  Future<void> _toggleCompleted(String id) async {
    setState(() {
      if (_completedIds.contains(id)) {
        _completedIds.remove(id);
      } else {
        _completedIds.add(id);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_doneKey, jsonEncode(_completedIds.toList()));
  }

  (String, Color) _priorityMeta(RiskSeverity severity) {
    return switch (severity) {
      RiskSeverity.high => ('High', const Color(0xFFC62828)),
      RiskSeverity.medium => ('Medium', const Color(0xFFED6C02)),
      RiskSeverity.low => ('Low', const Color(0xFF1565C0)),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visible = _filter == null
        ? _risks
        : _risks.where((r) => r.severity == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Follow-Up Checklist'),
        actions: [
          IconButton(
            tooltip: 'Refresh from checklist',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _loadData,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('All (${_risks.length})'),
                    selected: _filter == null,
                    onSelected: (_) => setState(() => _filter = null),
                  ),
                ),
                for (final severity in RiskSeverity.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_priorityMeta(severity).$1),
                      selected: _filter == severity,
                      onSelected: (_) => setState(() => _filter = severity),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (visible.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.verified_rounded, size: 42, color: Color(0xFF2E7D32)),
                    SizedBox(height: 10),
                    Text(
                      'No pending follow-up actions in this filter.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          else
            for (final risk in visible) ...[
              Builder(builder: (context) {
                final meta = _priorityMeta(risk.severity);
                final isDone = _completedIds.contains(risk.id);
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: CheckboxListTile(
                    value: isDone,
                    onChanged: (_) => _toggleCompleted(risk.id),
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            risk.title,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              decoration: isDone ? TextDecoration.lineThrough : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: meta.$2.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            meta.$1,
                            style: TextStyle(
                              color: meta.$2,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '${risk.recommendedAction}\nWhy: ${risk.reason}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ),
                );
              }),
            ],
        ],
      ),
    );
  }
}
