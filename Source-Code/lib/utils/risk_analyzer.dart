enum RiskSeverity { high, medium, low }

class IdentifiedRisk {
  const IdentifiedRisk({
    required this.id,
    required this.title,
    required this.category,
    required this.severity,
    required this.reason,
    required this.recommendedAction,
    this.source = 'Checklist',
  });

  final String id;
  final String title;
  final String category;
  final RiskSeverity severity;
  final String reason;
  final String recommendedAction;
  final String source;
}

abstract final class RiskAnalyzer {
  static const _catalog = <String, IdentifiedRisk>{
    'pw_unique': IdentifiedRisk(
      id: 'pw_unique',
      title: 'Reused passwords across accounts',
      category: 'Passwords',
      severity: RiskSeverity.high,
      reason: 'If one site leaks your password, attackers can open your other accounts.',
      recommendedAction: 'Set a unique password for email, banking, and social apps.',
    ),
    'pw_long': IdentifiedRisk(
      id: 'pw_long',
      title: 'Short passwords in use',
      category: 'Passwords',
      severity: RiskSeverity.medium,
      reason: 'Short passwords can be guessed quickly by automated tools.',
      recommendedAction: 'Use a passphrase of at least 12 characters with symbols.',
    ),
    'ac_2fa': IdentifiedRisk(
      id: 'ac_2fa',
      title: 'Two-factor authentication (2FA) missing',
      category: 'Accounts',
      severity: RiskSeverity.high,
      reason: 'A stolen password alone can let someone log into your account.',
      recommendedAction: 'Enable 2FA on email, banking, and primary social accounts.',
    ),
    'pr_docs': IdentifiedRisk(
      id: 'pr_docs',
      title: 'Sensitive personal details exposed',
      category: 'Privacy',
      severity: RiskSeverity.high,
      reason: 'Public IDs or addresses can be abused for impersonation or scams.',
      recommendedAction: 'Remove personal documents and addresses from public posts.',
    ),
    'pr_social': IdentifiedRisk(
      id: 'pr_social',
      title: 'Public social media visibility',
      category: 'Privacy',
      severity: RiskSeverity.medium,
      reason: 'Strangers can gather personal information for targeted phishing.',
      recommendedAction: 'Switch social profiles to Private or Friends-only.',
    ),
    'pr_perms': IdentifiedRisk(
      id: 'pr_perms',
      title: 'Unnecessary app permissions active',
      category: 'Privacy',
      severity: RiskSeverity.low,
      reason: 'Apps with extra access can collect more data than needed.',
      recommendedAction: 'Revoke unused location, microphone, or contacts permissions.',
    ),
    'dv_lock': IdentifiedRisk(
      id: 'dv_lock',
      title: 'Weak or missing device screen lock',
      category: 'Device Security',
      severity: RiskSeverity.high,
      reason: 'Anyone picking up your phone could open apps and messages.',
      recommendedAction: 'Enable a strong PIN, fingerprint, or face unlock.',
    ),
    'dv_updates': IdentifiedRisk(
      id: 'dv_updates',
      title: 'Device or app updates pending',
      category: 'Device Security',
      severity: RiskSeverity.medium,
      reason: 'Outdated software leaves known security holes open.',
      recommendedAction: 'Install pending OS and app updates.',
    ),
    'dv_wifi': IdentifiedRisk(
      id: 'dv_wifi',
      title: 'Risky public Wi-Fi habits',
      category: 'Device Security',
      severity: RiskSeverity.medium,
      reason: 'Unsecured public Wi-Fi can expose logins or payment data.',
      recommendedAction: 'Switch to mobile data for banking or sensitive logins.',
    ),
  };

  /// Returns missing safety actions sorted from highest to lowest severity.
  static List<IdentifiedRisk> identifyFromChecklist(Set<String> checkedIds) {
    final risks = <IdentifiedRisk>[];
    for (final entry in _catalog.entries) {
      if (!checkedIds.contains(entry.key)) {
        risks.add(entry.value);
      }
    }
    risks.sort((a, b) => a.severity.index.compareTo(b.severity.index));
    return risks;
  }

  /// Adds extra follow-up risk if an assessment score is below 60%.
  static List<IdentifiedRisk> combine({
    required Set<String> checkedIds,
    required int assessmentScore,
    required int assessmentTotal,
  }) {
    final risks = identifyFromChecklist(checkedIds);
    final percent = assessmentTotal == 0
        ? 100
        : ((assessmentScore / assessmentTotal) * 100).round();
    if (percent < 60) {
      risks.insert(
        0,
        const IdentifiedRisk(
          id: 'assessment_review',
          title: 'Review phishing & scam awareness',
          category: 'Assessment',
          severity: RiskSeverity.high,
          reason: 'Your recent assessment score indicates key online safety gaps.',
          recommendedAction: 'Re-read Phishing Awareness and Password Security guides.',
          source: 'Assessment',
        ),
      );
    }
    return risks;
  }
}
