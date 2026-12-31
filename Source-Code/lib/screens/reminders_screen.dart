import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/storage_service.dart';
import '../utils/risk_analyzer.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  static const _enabledKey = 'guardia_reminders_enabled_v1';
  static const _freqKey = 'guardia_reminders_freq_v1';

  final _storage = StorageService();
  bool _enabled = true;
  String _frequency = 'Weekly';
  int _incompleteChecklist = 0;
  int _pendingActions = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final checked = await _storage.loadChecklist();
    final doneActions = await _storage.loadCompletedActions();
    final risks = RiskAnalyzer.identifyFromChecklist(checked);

    if (!mounted) return;
    setState(() {
      _enabled = prefs.getBool(_enabledKey) ?? true;
      _frequency = prefs.getString(_freqKey) ?? 'Weekly';
      _incompleteChecklist = (12 - checked.length).clamp(0, 12);
      _pendingActions = risks.where((r) => !doneActions.contains(r.id)).length;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, _enabled);
    await prefs.setString(_freqKey, _frequency);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Reminders')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Card(
            child: SwitchListTile(
              value: _enabled,
              onChanged: (value) {
                setState(() => _enabled = value);
                _saveSettings();
              },
              secondary: Icon(Icons.notifications_active_rounded, color: colors.primary),
              title: const Text(
                'Enable safety reminders',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Get reminded about incomplete checklist items and pending actions.',
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reminder Frequency',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final freq in const ['Daily', 'Weekly', 'Monthly'])
                        ChoiceChip(
                          label: Text(freq),
                          selected: _frequency == freq,
                          onSelected: _enabled
                              ? (_) {
                                  setState(() => _frequency = freq);
                                  _saveSettings();
                                }
                              : null,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Pending Right Now',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.checklist_rounded, color: colors.primary),
                  title: const Text('Incomplete checklist items'),
                  trailing: Text(
                    '$_incompleteChecklist',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.flag_rounded, color: Color(0xFFED6C02)),
                  title: const Text('Pending follow-up actions'),
                  trailing: Text(
                    '$_pendingActions',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFFED6C02),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
