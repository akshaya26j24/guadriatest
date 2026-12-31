import 'package:flutter/material.dart';

class _AwarenessTopic {
  const _AwarenessTopic({
    required this.icon,
    required this.title,
    required this.summary,
    required this.points,
    required this.example,
  });

  final IconData icon;
  final String title;
  final String summary;
  final List<String> points;
  final String example;
}

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const _topics = <_AwarenessTopic>[
    _AwarenessTopic(
      icon: Icons.lock_rounded,
      title: 'Strong Passwords & 2FA',
      summary: 'Your password is the lock on your digital front door.',
      points: [
        'Use a different password for email, banking, and social apps.',
        'Pick long passphrases (3–4 simple words + numbers or symbols).',
        'Turn on two-factor authentication (2FA) wherever it is offered.',
      ],
      example: 'Instead of "rahul123", use something like "BlueRiver!Mango42".',
    ),
    _AwarenessTopic(
      icon: Icons.phishing_rounded,
      title: 'Spot Scams & Phishing',
      summary: 'Scammers often pretend to be a bank, courier, or friend.',
      points: [
        'Pause if a message creates urgency ("Act now or account closes").',
        'Never share OTPs, PINs, or passwords over phone or chat.',
        'Open official apps or websites directly instead of tapping links.',
      ],
      example: 'A text claiming your parcel is stuck with a strange short link is usually a scam.',
    ),
    _AwarenessTopic(
      icon: Icons.visibility_off_rounded,
      title: 'Protect Your Privacy',
      summary: 'You control who can see your photos, location, and details.',
      points: [
        'Review social media settings so only trusted people see posts.',
        'Avoid posting your home address, ID cards, or travel dates publicly.',
        'Deny app permissions (like location or contacts) that an app does not need.',
      ],
      example: 'A flashlight app does not need access to your contacts or microphone.',
    ),
    _AwarenessTopic(
      icon: Icons.devices_rounded,
      title: 'Devices & Safe Wi-Fi',
      summary: 'Updates fix security holes before attackers can use them.',
      points: [
        'Keep your phone, browser, and apps updated regularly.',
        'Use a screen lock (PIN, fingerprint, or face unlock).',
        'Avoid banking or entering passwords on unknown public Wi-Fi.',
      ],
      example: 'If you must use cafe Wi-Fi, switch to mobile data for bank transfers.',
    ),
    _AwarenessTopic(
      icon: Icons.gavel_rounded,
      title: 'Your Online Rights',
      summary: 'You have the right to privacy, safety, and fair reporting.',
      points: [
        'You can ask platforms to remove impersonation or abusive content.',
        'You can block and report accounts that harass or threaten you.',
        'Save screenshots, links, and timestamps before reporting an incident.',
      ],
      example: 'If someone copies your profile, report it as impersonation and keep proof.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Awareness')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colors.primaryContainer.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.lightbulb_rounded, color: colors.primary, size: 32),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Online Safety in Plain English',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Simple steps, real examples, and your everyday digital rights.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final topic in _topics) ...[
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                shape: const Border(),
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Icon(topic.icon, color: colors.primary),
                ),
                title: Text(
                  topic.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(topic.summary),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  for (final point in topic.points)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline_rounded,
                              size: 18, color: colors.primary),
                          const SizedBox(width: 8),
                          Expanded(child: Text(point)),
                        ],
                      ),
                    ),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Example: ${topic.example}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
