import 'package:flutter/material.dart';
import '../state/progress_store.dart';

class PrivacyQuizScreen extends StatefulWidget {
  const PrivacyQuizScreen({super.key});

  @override
  State<PrivacyQuizScreen> createState() => _PrivacyQuizScreenState();
}

class _PrivacyQuizScreenState extends State<PrivacyQuizScreen> {
  int _index = 0;
  int? _selected;
  int _score = 0;
  bool _finished = false;
  final Map<int, int> _answers = {};

  static const _questions = <_QuizQuestion>[
    _QuizQuestion(
      question: 'Which of the following is the strongest password?',
      options: ['password123', 'John1990', 'River!Mango7Sky42', 'Qwerty'],
      answer: 2,
      explanation: 'A long passphrase mixing unrelated words, numbers, and symbols is much harder to crack than short or predictable passwords.',
    ),
    _QuizQuestion(
      question: 'What does two-factor authentication (2FA) add to your account?',
      options: [
        'A longer password',
        'A second proof of identity beyond your password',
        'Automatic data backup',
        'Faster login without a password',
      ],
      answer: 1,
      explanation: '2FA requires a second factor (like an app code or fingerprint), so a stolen password alone is not enough to break in.',
    ),
    _QuizQuestion(
      question: 'You get an urgent text saying your bank account is locked with a link to verify. What should you do?',
      options: [
        'Click the link and enter your details immediately',
        'Forward it to friends to check',
        'Ignore the link and contact the bank through its official app or number',
        'Reply with your account number',
      ],
      answer: 2,
      explanation: 'Urgency plus a suspicious link is a classic phishing scam. Always verify through official channels, not the message link.',
    ),
    _QuizQuestion(
      question: 'Which information should you avoid sharing publicly on social media?',
      options: ['Your favorite color', 'Your home address and travel plans', 'A movie review', 'A hobby'],
      answer: 1,
      explanation: 'Your address and real-time location can put your safety at risk and help scammers target you.',
    ),
    _QuizQuestion(
      question: 'A website URL reads "https://paypa1.com/signin". What is the main concern?',
      options: [
        'It is a fake lookalike domain using "1" instead of "l"',
        'It is safe because it starts with https',
        'It is the official PayPal site',
        'It only works on mobile',
      ],
      answer: 0,
      explanation: 'HTTPS alone does not prove a site is genuine. Look carefully: "paypa1" is a typosquatted fake domain.',
    ),
    _QuizQuestion(
      question: 'What is the safest way to handle passwords across many accounts?',
      options: [
        'Reuse one strong password everywhere',
        'Write them in a public note',
        'Share them with trusted friends',
        'Use a password manager to create and store unique passwords',
      ],
      answer: 3,
      explanation: 'Unique passwords prevent one breach from compromising all your accounts; a password manager helps you keep track securely.',
    ),
    _QuizQuestion(
      question: 'Before posting a photo online, what should you check?',
      options: [
        'Only the filter',
        'For personal details like street signs, IDs, or location tags',
        'The photo file size',
        'Nothing needs checking',
      ],
      answer: 1,
      explanation: 'Photos can reveal locations, documents, and other private details even if you did not intend to share them.',
    ),
    _QuizQuestion(
      question: 'Which of these is a good habit on public Wi-Fi?',
      options: [
        'Log into your bank freely',
        'Turn off auto-join and use a trusted VPN or mobile data for sensitive tasks',
        'Connect to any network named "Free Wi-Fi"',
        'Share files with everyone on the network',
      ],
      answer: 1,
      explanation: 'Public networks can be intercepted or fake. Avoid sensitive activity or protect it with a trusted VPN.',
    ),
    _QuizQuestion(
      question: 'Someone asks for your one-time verification code (OTP) by phone. What should you do?',
      options: [
        'Share it if they sound polite',
        'Share it only if they claim to be support',
        'Never share it — no legitimate service asks for your OTP',
        'Send it by text instead of saying it',
      ],
      answer: 2,
      explanation: 'OTPs are meant only for you. Giving one away lets an attacker take over your account.',
    ),
    _QuizQuestion(
      question: 'Why are software and app updates important for privacy and security?',
      options: [
        'They add new emojis',
        'They patch security vulnerabilities attackers can exploit',
        'They delete all your data',
        'They are only for newer phones',
      ],
      answer: 1,
      explanation: 'Updates often fix known flaws. Delaying them leaves your device exposed to known attacks.',
    ),
  ];

  void _select(int i) {
    if (_selected != null) return;
    setState(() {
      _selected = i;
      _answers[_index] = i;
      if (i == _questions[_index].answer) _score++;
    });
  }

  void _next() {
    setState(() {
      if (_index < _questions.length - 1) {
        _index++;
        _selected = null;
      } else {
        _finished = true;
        ProgressScope.of(context).recordQuiz('Privacy Quiz', (_score / _questions.length * 100).round());
      }
    });
  }

  void _restart() {
    setState(() {
      _index = 0;
      _selected = null;
      _score = 0;
      _answers.clear();
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07131F),
      body: Stack(
        children: [
          const _Bg(),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                      ),
                      const SizedBox(width: 4),
                      const Expanded(
                        child: Text(
                          'Digital Privacy Quiz',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
                      if (!_finished)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00E5A0).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
                          ),
                          child: Text(
                            '$_score pts',
                            style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: _finished ? _result() : _questionView(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _questionView() {
    final q = _questions[_index];
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Question ${_index + 1} of ${_questions.length}', style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 13, fontWeight: FontWeight.w700)),
              const Spacer(),
              Text('${((_index + 1) / _questions.length * 100).round()}%', style: const TextStyle(color: Colors.white54, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (_index + 1) / _questions.length,
              minHeight: 6,
              backgroundColor: Colors.white.withOpacity(0.08),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00E5A0)),
            ),
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0F2230),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Text(
              q.question,
              style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700, height: 1.45),
            ),
          ),
          const SizedBox(height: 18),
          ...List.generate(q.options.length, (i) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _OptionCard(
                  label: String.fromCharCode(65 + i),
                  text: q.options[i],
                  state: _optionState(i, q.answer),
                  onTap: () => _select(i),
                ),
              )),
          if (_selected != null) ...[
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF64B5F6).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.22)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _selected == q.answer ? Icons.check_circle_rounded : Icons.info_outline_rounded,
                    color: _selected == q.answer ? const Color(0xFF00E5A0) : const Color(0xFF64B5F6),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      q.explanation,
                      style: TextStyle(color: Colors.white.withOpacity(0.82), fontSize: 13, height: 1.55),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00E5A0),
                  foregroundColor: const Color(0xFF062A1E),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  _index < _questions.length - 1 ? 'Next Question' : 'See Results',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  _OptionState _optionState(int i, int answer) {
    if (_selected == null) return _OptionState.idle;
    if (i == answer) return _OptionState.correct;
    if (i == _selected) return _OptionState.wrong;
    return _OptionState.idle;
  }

  Widget _result() {
    final total = _questions.length;
    final incorrect = total - _score;
    final pct = (_score / total * 100).round();
    final title = pct >= 80 ? 'Privacy Pro!' : pct >= 50 ? 'Good Foundation' : 'Keep Learning';
    final color = pct >= 80 ? const Color(0xFF00E5A0) : pct >= 50 ? const Color(0xFF64B5F6) : const Color(0xFFFFB74D);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F3A3A), Color(0xFF102A40)],
              ),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withOpacity(0.12),
                    border: Border.all(color: color.withOpacity(0.45), width: 2),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('$_score/$total', style: TextStyle(color: color, fontSize: 36, fontWeight: FontWeight.w800)),
                        Text('$pct% score', style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(child: _summaryChip(Icons.check_circle_rounded, 'Correct', '$_score', const Color(0xFF00E5A0))),
                    const SizedBox(width: 10),
                    Expanded(child: _summaryChip(Icons.cancel_rounded, 'Incorrect', '$incorrect', const Color(0xFFFF8A80))),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Icon(Icons.fact_check_rounded, color: Color(0xFF7FFFD4), size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Text('Answer Review', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text('Your answer, the correct answer, and why.', style: TextStyle(color: Colors.white.withOpacity(0.62), fontSize: 13)),
          const SizedBox(height: 14),
          ...List.generate(total, (i) {
            final q = _questions[i];
            final chosen = _answers[i];
            final isCorrect = chosen == q.answer;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ReviewCard(question: q, number: i + 1, chosen: chosen, isCorrect: isCorrect),
            );
          }),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _restart,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try Again', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00E5A0),
                foregroundColor: const Color(0xFF062A1E),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Back to Dashboard', style: TextStyle(color: Color(0xFF7FFFD4))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryChip(IconData icon, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.28)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.w800)),
                Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final _QuizQuestion question;
  final int number;
  final int? chosen;
  final bool isCorrect;
  const _ReviewCard({
    required this.question,
    required this.number,
    required this.chosen,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    final ok = const Color(0xFF00E5A0);
    final bad = const Color(0xFFFF8A80);
    final statusColor = isCorrect ? ok : bad;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: statusColor.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(color: statusColor.withOpacity(0.14), borderRadius: BorderRadius.circular(8)),
                child: Center(child: Text('$number', style: TextStyle(color: statusColor, fontSize: 13, fontWeight: FontWeight.w800))),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Question $number',
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(color: statusColor.withOpacity(0.14), borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(isCorrect ? Icons.check_rounded : Icons.close_rounded, color: statusColor, size: 14),
                    const SizedBox(width: 4),
                    Text(isCorrect ? 'Correct' : 'Incorrect', style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(question.question, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700, height: 1.45)),
          const SizedBox(height: 12),
          _answerLine('Your answer', chosen, isCorrect ? ok : bad),
          const SizedBox(height: 6),
          _answerLine('Correct answer', question.answer, ok),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF64B5F6).withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.18)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF64B5F6), size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    question.explanation,
                    style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12.5, height: 1.55),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _answerLine(String label, int? idx, Color color) {
    final text = idx == null ? 'No answer' : '${String.fromCharCode(65 + idx)}. ${question.options[idx]}';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: ', style: const TextStyle(color: Colors.white54, fontSize: 12.5, fontWeight: FontWeight.w600)),
        Expanded(
          child: Text(text, style: TextStyle(color: color, fontSize: 12.5, fontWeight: FontWeight.w700, height: 1.4)),
        ),
      ],
    );
  }
}

enum _OptionState { idle, correct, wrong }

class _OptionCard extends StatelessWidget {
  final String label;
  final String text;
  final _OptionState state;
  final VoidCallback onTap;
  const _OptionCard({required this.label, required this.text, required this.state, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color border = Colors.white.withOpacity(0.1);
    Color bg = const Color(0xFF0F2230);
    Color labelColor = Colors.white54;
    IconData? icon;
    if (state == _OptionState.correct) {
      border = const Color(0xFF00E5A0).withOpacity(0.65);
      bg = const Color(0xFF00E5A0).withOpacity(0.1);
      labelColor = const Color(0xFF00E5A0);
      icon = Icons.check_circle_rounded;
    } else if (state == _OptionState.wrong) {
      border = const Color(0xFFFF8A80).withOpacity(0.65);
      bg = const Color(0xFFFF8A80).withOpacity(0.1);
      labelColor = const Color(0xFFFF8A80);
      icon = Icons.cancel_rounded;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: labelColor.withOpacity(0.14),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: labelColor.withOpacity(0.35)),
              ),
              child: Center(
                child: Text(label, style: TextStyle(color: labelColor, fontSize: 14, fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: Colors.white.withOpacity(state == _OptionState.idle ? 0.9 : 0.96),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1.45,
                ),
              ),
            ),
            if (icon != null) Icon(icon, color: labelColor, size: 20),
          ],
        ),
      ),
    );
  }
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;
  final String explanation;
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
    required this.explanation,
  });
}

class _Bg extends StatelessWidget {
  const _Bg();
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)]))),
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.14), Colors.transparent])))),
      ],
    );
  }
}

