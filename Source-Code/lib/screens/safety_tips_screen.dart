import 'package:flutter/material.dart';

class SafetyTipsScreen extends StatelessWidget {
  const SafetyTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const tips = [
      ('Lock every account', 'Turn on 2FA for email, banking, and social media.'),
      ('Think before you click', 'Verify links and sender addresses before opening.'),
      ('Keep software current', 'Updates fix security bugs before attackers use them.'),
      ('Back up important files', 'Save photos and documents to a secure backup.'),
    ];

    const threats = [
      (Icons.phishing_rounded, 'Phishing', 'Fake messages trying to steal passwords or OTPs.'),
      (Icons.bug_report_rounded, 'Malware', 'Harmful apps or files hidden in unofficial downloads.'),
      (Icons.person_off_rounded, 'Impersonation', 'Fake profiles pretending to be you or someone you know.'),
      (Icons.wifi_off_rounded, 'Unsecured Wi-Fi', 'Public networks that can expose sensitive logins.'),
    ];

    const resources = [
      ('Cybercrime Reporting (India)', 'cybercrime.gov.in • Helpline 1930'),
      ('Google Safety Center', 'safety.google'),
      ('StaySafeOnline (NCA)', 'staysafeonline.org'),
      ('Have I Been Pwned', 'haveibeenpwned.com (check data breaches)'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Tips & Resources')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Text(
            'Everyday Safety Tips',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final tip in tips)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(Icons.tips_and_updates_rounded, color: colors.primary),
                title: Text(tip.$1, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(tip.$2),
              ),
            ),
          const SizedBox(height: 14),
          Text(
            'Common Online Threats',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final threat in threats)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFFFEBEE),
                  child: Icon(threat.$1, color: const Color(0xFFC62828)),
                ),
                title: Text(threat.$2, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(threat.$3),
              ),
            ),
          const SizedBox(height: 14),
          Text(
            'Trusted Learning Resources',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final res in resources)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(Icons.public_rounded, color: colors.secondary),
                title: Text(res.$1, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(res.$2),
              ),
            ),
        ],
      ),
    );
  }
}
