import 'package:flutter/material.dart';

class PrivacyProtectionScreen extends StatelessWidget {
  const PrivacyProtectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const keepPrivate = [
      ('Identity & Finance', 'Aadhaar/ID numbers, bank details, OTPs, and card CVV.'),
      ('Location & Routine', 'Home address, live location, and upcoming travel dates.'),
      ('Private Photos', 'Avoid uploading sensitive documents or personal photos publicly.'),
    ];

    const privacySteps = [
      (
        Icons.admin_panel_settings_rounded,
        'Review Social Privacy Settings',
        'Set profiles to Private/Friends-only and turn off location tagging on posts.',
      ),
      (
        Icons.apps_rounded,
        'Limit App Permissions',
        'Only allow camera, microphone, contacts, and location while using the app.',
      ),
      (
        Icons.cookie_outlined,
        'Reduce Online Tracking',
        'Reject non-essential cookies and clear browsing history regularly.',
      ),
      (
        Icons.delete_outline_rounded,
        'Remove Unused Accounts',
        'Delete old apps and online accounts you no longer use to shrink your footprint.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Protection')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: colors.primaryContainer.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.visibility_off_rounded, color: colors.primary, size: 32),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Protect Your Personal Information',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Share only what is necessary online and review who can access your data.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'What to Keep Private',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final item in keepPrivate)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.lock_person_rounded, color: Color(0xFFC62828)),
                title: Text(item.$1, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(item.$2),
              ),
            ),
          const SizedBox(height: 14),
          Text(
            'Practical Privacy Steps',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final step in privacySteps)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Icon(step.$1, color: colors.primary),
                ),
                title: Text(step.$2, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(step.$3),
              ),
            ),
        ],
      ),
    );
  }
}
