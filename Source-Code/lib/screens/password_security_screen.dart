import 'package:flutter/material.dart';

class PasswordSecurityScreen extends StatefulWidget {
  const PasswordSecurityScreen({super.key});

  @override
  State<PasswordSecurityScreen> createState() => _PasswordSecurityScreenState();
}

class _PasswordSecurityScreenState extends State<PasswordSecurityScreen> {
  final _controller = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _strengthScore(String value) {
    if (value.isEmpty) return 0;
    var score = 0;
    if (value.length >= 8) score++;
    if (value.length >= 12) score++;
    if (RegExp(r'[A-Z]').hasMatch(value)) score++;
    if (RegExp(r'[a-z]').hasMatch(value)) score++;
    if (RegExp(r'[0-9]').hasMatch(value)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score++;
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = _controller.text;
    final score = _strengthScore(text);
    final ratio = score / 6.0;

    final (label, color) = switch (score) {
      0 => ('Type a sample password to test', colors.outline),
      <= 2 => ('Weak — easy to guess', const Color(0xFFC62828)),
      <= 4 => ('Fair — add length & symbols', const Color(0xFFED6C02)),
      _ => ('Strong — great protection', const Color(0xFF2E7D32)),
    };

    const guidelines = [
      'Use at least 12 characters whenever possible.',
      'Mix uppercase letters, lowercase letters, numbers, and symbols.',
      'Never reuse the same password for email, banking, and social apps.',
      'Use a trusted password manager to remember unique logins.',
      'Turn on two-factor authentication (2FA) for extra security.',
    ];

    const examples = [
      ('Weak', 'rahul1234', 'Uses a common name and simple numbers.', false),
      ('Weak', 'Password@1', 'Very common word with predictable ending.', false),
      ('Strong', 'BlueRiver!Mango42', 'Easy to remember passphrase with mix of chars.', true),
      ('Strong', 'k9#TeaLeaf_Train7', 'Long, unique, and hard for software to guess.', true),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Password Security')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Password Strength Checker',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Checked locally on your device — never sent or saved.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _controller,
                    obscureText: _obscure,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: 'Try a sample password',
                      prefixIcon: const Icon(Icons.key_rounded),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 8,
                      color: color,
                      backgroundColor: colors.surfaceContainerHighest,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Strong Password Guidelines',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (final rule in guidelines)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_rounded, color: colors.primary, size: 18),
                          const SizedBox(width: 10),
                          Expanded(child: Text(rule)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Weak vs. Strong Examples',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final ex in examples)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(
                  ex.$4 ? Icons.verified_user_rounded : Icons.gpp_bad_rounded,
                  color: ex.$4 ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
                ),
                title: Text(
                  ex.$2,
                  style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w700),
                ),
                subtitle: Text('${ex.$1}: ${ex.$3}'),
              ),
            ),
        ],
      ),
    );
  }
}
