import 'package:flutter/material.dart';

class _SearchItem {
  const _SearchItem({
    required this.title,
    required this.type,
    required this.description,
    required this.icon,
  });

  final String title;
  final String type;
  final String description;
  final IconData icon;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _selectedType = 'All';

  static const _types = ['All', 'Topic', 'Threat', 'Resource'];
  static const _catalog = <_SearchItem>[
    _SearchItem(
      title: 'Strong Passwords & 2FA',
      type: 'Topic',
      description: 'Use 12+ character passphrases and enable two-factor authentication.',
      icon: Icons.lock_rounded,
    ),
    _SearchItem(
      title: 'Privacy Protection',
      type: 'Topic',
      description: 'Keep IDs, addresses, and social media profiles private.',
      icon: Icons.visibility_off_rounded,
    ),
    _SearchItem(
      title: 'Device & Wi-Fi Safety',
      type: 'Topic',
      description: 'Install updates promptly and avoid banking on public Wi-Fi.',
      icon: Icons.devices_rounded,
    ),
    _SearchItem(
      title: 'Your Online Rights',
      type: 'Topic',
      description: 'Block, report impersonation, and save evidence before reporting.',
      icon: Icons.gavel_rounded,
    ),
    _SearchItem(
      title: 'Phishing',
      type: 'Threat',
      description: 'Fake emails, texts, or links designed to steal OTPs and logins.',
      icon: Icons.phishing_rounded,
    ),
    _SearchItem(
      title: 'Malware',
      type: 'Threat',
      description: 'Harmful apps or downloads from unofficial sources.',
      icon: Icons.bug_report_rounded,
    ),
    _SearchItem(
      title: 'Impersonation Scams',
      type: 'Threat',
      description: 'Fake profiles pretending to be friends, banks, or couriers.',
      icon: Icons.person_off_rounded,
    ),
    _SearchItem(
      title: 'Cybercrime Reporting Portal',
      type: 'Resource',
      description: 'cybercrime.gov.in • Helpline 1930 for reporting cyber fraud.',
      icon: Icons.support_agent_rounded,
    ),
    _SearchItem(
      title: 'Google Safety Center',
      type: 'Resource',
      description: 'safety.google — Practical guides on privacy and account security.',
      icon: Icons.public_rounded,
    ),
    _SearchItem(
      title: 'Have I Been Pwned',
      type: 'Resource',
      description: 'haveibeenpwned.com — Check if your email appeared in a breach.',
      icon: Icons.verified_user_rounded,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final query = _controller.text.trim().toLowerCase();

    final results = _catalog.where((item) {
      final matchesType = _selectedType == 'All' || item.type == _selectedType;
      final matchesQuery = query.isEmpty ||
          item.title.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query) ||
          item.type.toLowerCase().contains(query);
      return matchesType && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Safety Library')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          TextField(
            controller: _controller,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search topics, threats, or resources...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _controller.clear();
                        setState(() {});
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              filled: true,
              fillColor: theme.cardColor,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final type in _types)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(type),
                      selected: _selectedType == type,
                      onSelected: (_) => setState(() => _selectedType = type),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (results.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text('No matching safety topics, threats, or resources found.'),
                ),
              ),
            )
          else
            for (final item in results)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: colors.primaryContainer,
                    child: Icon(item.icon, color: colors.primary),
                  ),
                  title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${item.type} • ${item.description}'),
                ),
              ),
        ],
      ),
    );
  }
}
