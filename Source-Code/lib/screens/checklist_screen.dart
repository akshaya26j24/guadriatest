import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ChecklistItem {
  const _ChecklistItem({
    required this.id,
    required this.category,
    required this.title,
    required this.detail,
  });

  final String id;
  final String category;
  final String title;
  final String detail;
}

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  static const _storageKey = 'guardia_interactive_checklist_v1';
  static const _categories = ['All', 'Passwords', 'Privacy', 'Accounts', 'Device Security'];

  static const _items = <_ChecklistItem>[
    _ChecklistItem(
      id: 'pw_unique',
      category: 'Passwords',
      title: 'Use unique passwords for important accounts',
      detail: 'Email, banking, and social accounts should not share a password.',
    ),
    _ChecklistItem(
      id: 'pw_long',
      category: 'Passwords',
      title: 'Passwords are at least 12 characters long',
      detail: 'Use passphrases with numbers and symbols.',
    ),
    _ChecklistItem(
      id: 'pw_manager',
      category: 'Passwords',
      title: 'Save logins in a password manager',
      detail: 'Avoid writing passwords in plain notes or chats.',
    ),
    _ChecklistItem(
      id: 'pr_social',
      category: 'Privacy',
      title: 'Set social profiles to private',
      detail: 'Limit who can see your posts, photos, and contact info.',
    ),
    _ChecklistItem(
      id: 'pr_perms',
      category: 'Privacy',
      title: 'Review app permissions',
      detail: 'Turn off unnecessary access to location, contacts, or mic.',
    ),
    _ChecklistItem(
      id: 'pr_docs',
      category: 'Privacy',
      title: 'Avoid posting ID cards or home address',
      detail: 'Keep sensitive documents and live travel plans private.',
    ),
    _ChecklistItem(
      id: 'ac_2fa',
      category: 'Accounts',
      title: 'Enable two-factor authentication (2FA)',
      detail: 'Adds a second verification step to stop unauthorized logins.',
    ),
    _ChecklistItem(
      id: 'ac_recovery',
      category: 'Accounts',
      title: 'Update recovery email and phone number',
      detail: 'Helps you regain access quickly if locked out.',
    ),
    _ChecklistItem(
      id: 'ac_sessions',
      category: 'Accounts',
      title: 'Sign out of unused devices and apps',
      detail: 'Check active sessions in your account security settings.',
    ),
    _ChecklistItem(
      id: 'dv_lock',
      category: 'Device Security',
      title: 'Use a strong screen lock',
      detail: 'Set a PIN, fingerprint, or face unlock on your phone.',
    ),
    _ChecklistItem(
      id: 'dv_updates',
      category: 'Device Security',
      title: 'Keep OS and apps updated',
      detail: 'Install security updates promptly.',
    ),
    _ChecklistItem(
      id: 'dv_wifi',
      category: 'Device Security',
      title: 'Avoid banking on public Wi-Fi',
      detail: 'Use mobile data for sensitive transactions.',
    ),
  ];

  final Set<String> _checkedIds = {};
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final list = List<String>.from(jsonDecode(raw) as List);
      if (!mounted) return;
      setState(() => _checkedIds
        ..clear()
        ..addAll(list));
    } catch (_) {}
  }

  Future<void> _saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_checkedIds.toList()));
  }

  void _toggle(String id) {
    setState(() {
      if (_checkedIds.contains(id)) {
        _checkedIds.remove(id);
      } else {
        _checkedIds.add(id);
      }
    });
    _saveState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final visibleItems = _selectedCategory == 'All'
        ? _items
        : _items.where((i) => i.category == _selectedCategory).toList();
    final doneCount = _checkedIds.length;
    final totalCount = _items.length;
    final progress = totalCount == 0 ? 0.0 : doneCount / totalCount;

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Checklist')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Checklist Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '$doneCount / $totalCount done',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(value: progress, minHeight: 8),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final category in _categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: _selectedCategory == category,
                      onSelected: (_) => setState(() => _selectedCategory = category),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          for (final item in visibleItems)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: CheckboxListTile(
                value: _checkedIds.contains(item.id),
                onChanged: (_) => _toggle(item.id),
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    decoration: _checkedIds.contains(item.id)
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                subtitle: Text('${item.category} • ${item.detail}'),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
        ],
      ),
    );
  }
}
