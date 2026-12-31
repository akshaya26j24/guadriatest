import 'package:flutter/material.dart';

class AssessmentResultsScreen extends StatelessWidget {
  const AssessmentResultsScreen({
    super.key,
    required this.score,
    required this.total,
    this.onRetake,
    this.onOpenChecklist,
  });

  final int score;
  final int total;
  final VoidCallback? onRetake;
  final VoidCallback? onOpenChecklist;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final percent = total == 0 ? 0 : ((score / total) * 100).round();

    final (level, color, icon, suggestions) = switch (percent) {
      >= 80 => (
          'Strong Safety Level',
          const Color(0xFF2E7D32),
          Icons.verified_user_rounded,
          const [
            'Keep using unique passphrases and 2FA across all accounts.',
            'Review app permissions every few months.',
            'Share these safety habits with family and friends.',
          ],
        ),
      >= 50 => (
          'Moderate Safety Level',
          const Color(0xFFED6C02),
          Icons.shield_outlined,
          const [
            'Turn on two-factor authentication (2FA) for email and banking.',
            'Double-check links before tapping urgent messages.',
            'Complete the missing items in your Safety Checklist.',
          ],
        ),
      _ => (
          'Needs Attention',
          const Color(0xFFC62828),
          Icons.warning_amber_rounded,
          const [
            'Start by updating weak or reused passwords right away.',
            'Never share OTPs, PINs, or passwords over chat or phone.',
            'Work through the prioritized Follow-Up Checklist step by step.',
          ],
        ),
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Assessment Results')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: color.withValues(alpha: 0.14),
                    child: Icon(icon, size: 38, color: color),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    '$percent%',
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                  Text(
                    '$score out of $total correct',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Chip(
                    label: Text(
                      level,
                      style: TextStyle(color: color, fontWeight: FontWeight.w700),
                    ),
                    backgroundColor: color.withValues(alpha: 0.10),
                    side: BorderSide(color: color.withValues(alpha: 0.30)),
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: (percent / 100).clamp(0.0, 1.0),
                      minHeight: 10,
                      color: color,
                      backgroundColor: colors.surfaceContainerHighest,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Recommended Next Steps',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (final tip in suggestions)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline_rounded,
                              size: 18, color: colors.primary),
                          const SizedBox(width: 10),
                          Expanded(child: Text(tip)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          if (onOpenChecklist != null)
            FilledButton.icon(
              onPressed: onOpenChecklist,
              icon: const Icon(Icons.checklist_rounded),
              label: const Text('Open safety checklist'),
            ),
          if (onRetake != null) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onRetake,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retake assessment'),
            ),
          ],
        ],
      ),
    );
  }
}
