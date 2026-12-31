import 'package:flutter/material.dart';

class PhishingAwarenessScreen extends StatelessWidget {
  const PhishingAwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const fakeLinks = [
      ('Suspicious', 'http://bank-secure-login.verify-now.xyz', 'Strange domain and no HTTPS.'),
      ('Suspicious', 'https://amaz0n-prize-claim.info', 'Uses "0" instead of "o" to trick you.'),
      ('Safe habit', 'Open your official bank app directly', 'Never rely on links inside texts.'),
    ];

    const fakeMessages = [
      (
        Icons.account_balance_rounded,
        'Fake Bank Alert',
        '"Your account will be blocked in 10 minutes. Click here to verify OTP."',
      ),
      (
        Icons.local_shipping_rounded,
        'Parcel Delivery Scam',
        '"Delivery failed due to wrong address. Pay Rs. 20 via this link."',
      ),
      (
        Icons.card_giftcard_rounded,
        'Prize or Job Offer',
        '"Congratulations! You won a reward. Share your bank details to claim."',
      ),
    ];

    const prevention = [
      'Never share OTPs, PINs, CVV numbers, or passwords with anyone.',
      'Check the sender email address and domain spelling carefully.',
      'Pause when a message uses fear, urgency, or "too good to be true" offers.',
      'Call the company using its official website number if you are unsure.',
      'Report and block suspicious numbers, emails, and accounts immediately.',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Phishing Awareness')),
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
                Icon(Icons.phishing_rounded, color: colors.primary, size: 32),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What is Phishing?',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Phishing is when scammers send fake emails, texts, or links pretending to be someone you trust to steal your money or passwords.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Suspicious Links',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final item in fakeLinks)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(
                  item.$1 == 'Safe habit'
                      ? Icons.verified_rounded
                      : Icons.link_off_rounded,
                  color: item.$1 == 'Safe habit'
                      ? const Color(0xFF2E7D32)
                      : const Color(0xFFC62828),
                ),
                title: Text(
                  item.$2,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('${item.$1}: ${item.$3}'),
              ),
            ),
          const SizedBox(height: 14),
          Text(
            'Common Fake Messages',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final msg in fakeMessages)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Icon(msg.$1, color: colors.primary),
                ),
                title: Text(
                  msg.$2,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  msg.$3,
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ),
            ),
          const SizedBox(height: 14),
          Text(
            'How to Prevent Phishing',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (final step in prevention)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.shield_outlined, size: 18, color: colors.primary),
                          const SizedBox(width: 10),
                          Expanded(child: Text(step)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
