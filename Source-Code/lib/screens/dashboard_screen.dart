import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.onStartChecklist,
    required this.onOpenFollowUp,
    required this.onOpenGuide,
    this.userName = 'there',
    this.scorePercent = 0,
    this.doneCount = 0,
    this.needsWorkCount = 0,
    this.missingCount = 0,
    this.totalCount = 15,
  });

  final VoidCallback onStartChecklist;
  final VoidCallback onOpenFollowUp;
  final VoidCallback onOpenGuide;
  final String userName;
  final int scorePercent;
  final int doneCount;
  final int needsWorkCount;
  final int missingCount;
  final int totalCount;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _entered = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _entered = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final progress = (widget.scorePercent / 100).clamp(0.0, 1.0);

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 680;
          final horizontalPadding = isWide ? 32.0 : 20.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  20,
                  horizontalPadding,
                  28,
                ),
                children: [
                  _buildHeader(theme, colors),
                  const SizedBox(height: 18),
                  _AnimatedSection(
                    visible: _entered,
                    delayMs: 0,
                    child: _buildWelcomeHero(colors, progress, isWide),
                  ),
                  const SizedBox(height: 18),
                  _AnimatedSection(
                    visible: _entered,
                    delayMs: 70,
                    child: _buildSafetyOverview(theme, colors, isWide),
                  ),
                  const SizedBox(height: 18),
                  _AnimatedSection(
                    visible: _entered,
                    delayMs: 130,
                    child: _buildQuickNavigation(theme, colors, isWide),
                  ),
                  const SizedBox(height: 22),
                  _AnimatedSection(
                    visible: _entered,
                    delayMs: 190,
                    child: _buildSafetyAreasSection(theme, colors, isWide),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, ColorScheme colors) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [colors.primary, colors.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withValues(alpha: 0.28),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.shield_rounded, color: Colors.white, size: 26),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'GUARDIA',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
              Text(
                'Welcome back, ${widget.userName}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Chip(
          avatar: Icon(Icons.offline_bolt_rounded, size: 16, color: colors.primary),
          label: const Text('Offline'),
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }

  Widget _buildWelcomeHero(ColorScheme colors, double progress, bool isWide) {
    return Container(
      padding: EdgeInsets.all(isWide ? 28 : 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D47A1), Color(0xFF1976D2), Color(0xFF0288D1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withValues(alpha: 0.30),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'SAFETY READINESS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '${widget.scorePercent}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: 0.22),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Check your online safety and know your rights',
            style: TextStyle(
              color: Colors.white,
              fontSize: isWide ? 24 : 20,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Complete your structured checklist to spot missing actions and build a prioritized follow-up plan.',
            style: TextStyle(color: Colors.white, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: widget.onStartChecklist,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF0D47A1),
                ),
                icon: const Icon(Icons.checklist_rounded),
                label: const Text('Start checklist'),
              ),
              OutlinedButton.icon(
                onPressed: widget.onOpenGuide,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.55)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                ),
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text('Read guide'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyOverview(ThemeData theme, ColorScheme colors, bool isWide) {
    final metrics = [
      ('Done', widget.doneCount, Icons.check_circle_rounded, const Color(0xFF2E7D32)),
      ('Needs Work', widget.needsWorkCount, Icons.build_circle_rounded, const Color(0xFFED6C02)),
      ('Missing', widget.missingCount, Icons.warning_rounded, const Color(0xFFC62828)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Safety Overview',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (var i = 0; i < metrics.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                    child: Column(
                      children: [
                        Icon(metrics[i].$3, color: metrics[i].$4, size: 22),
                        const SizedBox(height: 6),
                        Text(
                          '${metrics[i].$2}',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          metrics[i].$1,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildQuickNavigation(ThemeData theme, ColorScheme colors, bool isWide) {
    final cards = [
      _QuickActionCard(
        icon: Icons.flag_rounded,
        iconBg: const Color(0xFFE3F2FD),
        iconColor: const Color(0xFF1565C0),
        title: 'Follow-Up Plan',
        subtitle: 'Prioritize missing actions & save snapshots',
        onTap: widget.onOpenFollowUp,
      ),
      _QuickActionCard(
        icon: Icons.menu_book_rounded,
        iconBg: const Color(0xFFE1F5FE),
        iconColor: const Color(0xFF0277BD),
        title: 'Rights & Guide',
        subtitle: 'Plain-language tips, examples & steps',
        onTap: widget.onOpenGuide,
      ),
    ];

    if (isWide) {
      return Row(
        children: [
          Expanded(child: cards[0]),
          const SizedBox(width: 14),
          Expanded(child: cards[1]),
        ],
      );
    }

    return Column(
      children: [
        cards[0],
        const SizedBox(height: 12),
        cards[1],
      ],
    );
  }

  Widget _buildSafetyAreasSection(
    ThemeData theme,
    ColorScheme colors,
    bool isWide,
  ) {
    const areas = [
      (Icons.lock_rounded, 'Accounts & Passwords', 'Strong logins & 2FA'),
      (Icons.visibility_off_rounded, 'Privacy & Social', 'Sharing & data controls'),
      (Icons.devices_rounded, 'Devices & Networks', 'Updates & safe Wi-Fi'),
      (Icons.phishing_rounded, 'Scams & Phishing', 'Spot fake links & calls'),
      (Icons.gavel_rounded, 'Rights & Reporting', 'Know what to do next'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Safety Areas Covered',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: areas.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isWide ? 3 : 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: isWide ? 1.9 : 1.55,
          ),
          itemBuilder: (context, index) {
            final item = areas[index];
            return Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: widget.onStartChecklist,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item.$1, color: colors.primary, size: 24),
                      const SizedBox(height: 8),
                      Text(
                        item.$2,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.$3,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedSection extends StatelessWidget {
  const _AnimatedSection({
    required this.visible,
    required this.delayMs,
    required this.child,
  });

  final bool visible;
  final int delayMs;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: Duration(milliseconds: 350 + delayMs),
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: visible ? Offset.zero : const Offset(0, 0.06),
        duration: Duration(milliseconds: 380 + delayMs),
        curve: Curves.easeOutCubic,
        child: child,
      ),
    );
  }
}
