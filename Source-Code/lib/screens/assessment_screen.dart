import 'package:flutter/material.dart';

class _AssessmentQuestion {
  const _AssessmentQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({super.key});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  static const _questions = <_AssessmentQuestion>[
    _AssessmentQuestion(
      question: 'Which password is the strongest?',
      options: ['rahul1234', 'Password@1', 'BlueRiver!Mango42', '12345678'],
      correctIndex: 2,
      explanation: 'Long passphrases mixing words, numbers, and symbols are hardest to guess.',
    ),
    _AssessmentQuestion(
      question: 'A text says your bank account will close in 10 minutes and includes a link. What should you do?',
      options: [
        'Tap the link and enter your OTP',
        'Reply with your account number',
        'Ignore the link and check inside your official bank app',
        'Forward the link to friends',
      ],
      correctIndex: 2,
      explanation: 'Urgent threats with links are classic phishing. Always use official apps.',
    ),
    _AssessmentQuestion(
      question: 'What is the best extra protection for your email account?',
      options: [
        'Share your password with a friend',
        'Enable two-factor authentication (2FA)',
        'Use the same password everywhere',
        'Turn off screen lock',
      ],
      correctIndex: 1,
      explanation: '2FA stops attackers even if they learn your password.',
    ),
    _AssessmentQuestion(
      question: 'Which information is unsafe to post publicly on social media?',
      options: [
        'A photo of a sunset',
        'Your favorite movie',
        'Your home address and ID card photo',
        'A book review',
      ],
      correctIndex: 2,
      explanation: 'Personal IDs and addresses can be used for identity theft or scams.',
    ),
    _AssessmentQuestion(
      question: 'When using unknown public Wi-Fi, you should avoid:',
      options: [
        'Reading the news',
        'Banking and entering passwords',
        'Checking the weather',
        'Viewing public maps',
      ],
      correctIndex: 1,
      explanation: 'Public Wi-Fi can expose sensitive logins; use mobile data for banking.',
    ),
  ];

  final Map<int, int> _answers = {};
  bool _submitted = false;

  void _submit() {
    if (_answers.length < _questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please answer all ${_questions.length} questions (${_answers.length}/${_questions.length} answered).',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _submitted = true);
  }

  void _reset() {
    setState(() {
      _answers.clear();
      _submitted = false;
    });
  }

  int get _score {
    var total = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctIndex) total++;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Assessment')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          if (_submitted) ...[
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.65),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Icon(
                      _score >= 4 ? Icons.verified_rounded : Icons.info_outline_rounded,
                      size: 40,
                      color: colors.primary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Score: $_score / ${_questions.length}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _score >= 4
                          ? 'Great job! Review the tips below to stay sharp.'
                          : 'Good start — review the explanations below to boost your safety.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _reset,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retake assessment'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],
          for (var i = 0; i < _questions.length; i++)
            Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Q${i + 1}. ${_questions[i].question}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RadioGroup<int>(
                      groupValue: _answers[i],
                      onChanged: _submitted
                          ? (_) {}
                          : (value) {
                              if (value != null) {
                                setState(() => _answers[i] = value);
                              }
                            },
                      child: Column(
                        children: [
                          for (var j = 0; j < _questions[i].options.length; j++)
                            RadioListTile<int>(
                              value: j,
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: Text(_questions[i].options[j]),
                            ),
                        ],
                      ),
                    ),
                    if (_submitted) ...[
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _answers[i] == _questions[i].correctIndex
                              ? const Color(0xFFE8F5E9)
                              : const Color(0xFFFFEBEE),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _answers[i] == _questions[i].correctIndex
                              ? 'Correct: ${_questions[i].explanation}'
                              : 'Review: ${_questions[i].explanation}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          if (!_submitted)
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.fact_check_rounded),
              label: const Text('Submit assessment'),
            ),
        ],
      ),
    );
  }
}
