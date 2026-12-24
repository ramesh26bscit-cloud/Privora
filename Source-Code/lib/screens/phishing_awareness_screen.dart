import 'package:flutter/material.dart';
import '../state/progress_store.dart';
import '../widgets/complete_lesson_button.dart';

class PhishingAwarenessScreen extends StatefulWidget {
  const PhishingAwarenessScreen({super.key});

  @override
  State<PhishingAwarenessScreen> createState() => _PhishingAwarenessScreenState();
}

class _PhishingAwarenessScreenState extends State<PhishingAwarenessScreen> {
  int _quizIndex = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedOption;
  bool _finished = false;

  static const _questions = <_QuizQ>[
    _QuizQ(
      type: 'Message',
      prompt: '“Your bank account is locked! Click http://bank-secure-login.xyz now to verify within 10 minutes.”',
      options: ['Legit message', 'Phishing'],
      answer: 1,
      explanation: 'Urgency, threats, and a strange non-bank URL are classic phishing signs. Banks don\'t ask you to verify via random links.',
    ),
    _QuizQ(
      type: 'Website',
      prompt: 'URL shown: https://paypa1.com/signin (looks like PayPal, but the domain uses “1” instead of “l”).',
      options: ['Safe website', 'Fake website'],
      answer: 1,
      explanation: 'This is a lookalike domain (typosquatting). Always check the exact spelling of the domain before signing in.',
    ),
    _QuizQ(
      type: 'Message',
      prompt: 'A friend texts: “Is this you in this video?” with a random link, but the message feels out of character.',
      options: ['Normal message', 'Suspicious message'],
      answer: 1,
      explanation: 'Hacked accounts often send bait links. Verify with the person through another channel before clicking.',
    ),
    _QuizQ(
      type: 'Website',
      prompt: 'You typed https://www.microsoft.com yourself and see the padlock and correct domain.',
      options: ['Likely safe', 'Phishing'],
      answer: 0,
      explanation: 'Correct domain + HTTPS is a good sign. Still be cautious, but this is not a typical phishing indicator.',
    ),
  ];

  void _pick(int i) {
    if (_answered) return;
    setState(() {
      _selectedOption = i;
      _answered = true;
      if (i == _questions[_quizIndex].answer) _score++;
    });
  }

  void _next() {
    setState(() {
      if (_quizIndex < _questions.length - 1) {
        _quizIndex++;
        _answered = false;
        _selectedOption = null;
      } else {
        _finished = true;
        ProgressScope.of(context).recordQuiz('Phishing Quiz', (_score / _questions.length * 100).round());
      }
    });
  }

  void _reset() {
    setState(() {
      _quizIndex = 0;
      _score = 0;
      _answered = false;
      _selectedOption = null;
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
                          'Phishing & Scam Awareness',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _hero(),
                        const SizedBox(height: 24),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Phishing Awareness'),
                        const _SectionTitle(icon: Icons.phishing_rounded, title: 'What is a phishing attack?', color: Color(0xFFFF8A65)),
                        const SizedBox(height: 12),
                        _infoCard(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.sms_failed_outlined, title: 'Suspicious messages', color: Color(0xFFFFB74D)),
                        const SizedBox(height: 10),
                        _textMuted('Phishing often arrives as texts, emails, DMs, or calls. Watch for these red flags:'),
                        const SizedBox(height: 12),
                        const _RedFlagCard(icon: Icons.alarm_rounded, color: Color(0xFFFF8A65), title: 'Urgency or threats', detail: '"Act now!", "Account will be closed", or "You\'ll be fined" pressure you to react fast.'),
                        const SizedBox(height: 10),
                        const _RedFlagCard(icon: Icons.link_off_rounded, color: Color(0xFFFFB74D), title: 'Strange or shortened links', detail: 'Links that don\'t match the real company domain, or hide behind URL shorteners.'),
                        const SizedBox(height: 10),
                        const _RedFlagCard(icon: Icons.person_off_outlined, color: Color(0xFF64B5F6), title: 'Unknown or spoofed sender', detail: 'The name looks familiar but the email/number is odd, misspelled, or unexpected.'),
                        const SizedBox(height: 10),
                        const _RedFlagCard(icon: Icons.card_giftcard_rounded, color: Color(0xFFCE93D8), title: 'Too-good-to-be-true offers', detail: 'Prizes, refunds, or giveaways you didn\'t enter, asking you to "claim" via a link.'),
                        const SizedBox(height: 10),
                        const _RedFlagCard(icon: Icons.lock_open_rounded, color: Color(0xFF7FFFD4), title: 'Asks for sensitive info', detail: 'Requests for passwords, OTPs, PINs, or card details. Real services won\'t ask for these by message.'),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.language_rounded, title: 'Fake websites', color: Color(0xFF64B5F6)),
                        const SizedBox(height: 10),
                        _textMuted('Fake sites copy real brands to steal logins or payment details. Check these signs:'),
                        const SizedBox(height: 12),
                        const _RedFlagCard(icon: Icons.spellcheck_rounded, color: Color(0xFFFF8A65), title: 'Misspelled domain', detail: 'Example: paypa1.com, amaz0n-login.com. One character off is enough to trick you.'),
                        const SizedBox(height: 10),
                        const _RedFlagCard(icon: Icons.no_encryption_outlined, color: Color(0xFFFFB74D), title: 'No HTTPS / padlock issues', detail: 'A missing padlock or "Not secure" warning on a login/payment page is a red flag.'),
                        const SizedBox(height: 10),
                        const _RedFlagCard(icon: Icons.design_services_outlined, color: Color(0xFF64B5F6), title: 'Poor design or odd pop-ups', detail: 'Low-quality logos, spelling errors, or aggressive pop-ups asking for personal info.'),
                        const SizedBox(height: 10),
                        const _RedFlagCard(icon: Icons.travel_explore_rounded, color: Color(0xFF00E5A0), title: 'You didn\'t type the address', detail: 'Be cautious with sites opened from emails/ads. Type important addresses yourself or use bookmarks.'),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.checklist_rtl_rounded, title: 'How to identify & stay safe', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 12),
                        _checkCard(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.quiz_rounded, title: 'Spot the scam (quick check)', color: Color(0xFFCE93D8)),
                        const SizedBox(height: 10),
                        _textMuted('Tap an answer to test your instincts. No real links or data involved.'),
                        const SizedBox(height: 12),
                        _quizCard(),
                        const SizedBox(height: 20),
                        _bottomTip(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4A1F2A), Color(0xFF1A2A3A)],
        ),
        border: Border.all(color: const Color(0xFFFF8A65).withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFFFF8A65).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.phishing_rounded, color: Color(0xFFFF8A65), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Don\'t Take the Bait', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Phishing tricks you into giving away passwords, money, or personal info. Learn the signs so you can spot scams before they catch you.',
            style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _infoCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Phishing is a scam where attackers pretend to be someone you trust (a bank, delivery service, friend, or popular app) to steal your information or money.',
            style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 14, height: 1.65),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _Chip(icon: Icons.email_outlined, label: 'Fake emails'),
              _Chip(icon: Icons.sms_outlined, label: 'Text/DM scams'),
              _Chip(icon: Icons.call_outlined, label: 'Voice calls'),
              _Chip(icon: Icons.language_rounded, label: 'Fake websites'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _checkCard() {
    const items = [
      'Pause before you click — urgency is a red flag.',
      'Check the sender\'s full address/number, not just the name.',
      'Inspect the URL: look for misspellings and the real domain.',
      'Never share passwords, OTPs, or PINs over messages.',
      'Go to the official app/website yourself instead of using the link.',
      'When in doubt, contact the company using a trusted number or site.',
      'Report suspicious messages and block the sender.',
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.18)),
      ),
      child: Column(
        children: items
            .map((t) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 2),
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.14), shape: BoxShape.circle),
                        child: const Icon(Icons.check_rounded, color: Color(0xFF00E5A0), size: 12),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(t, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13, height: 1.55))),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget _quizCard() {
    if (_finished) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF0F2230),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFCE93D8).withOpacity(0.25)),
        ),
        child: Column(
          children: [
            const Icon(Icons.emoji_events_rounded, color: Color(0xFFFFD54F), size: 40),
            const SizedBox(height: 10),
            Text('You scored $_score/${_questions.length}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(
              _score == _questions.length ? 'Great job — you spotted the scams!' : 'Good practice. Review the red flags and try again.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Try again'),
              style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFCE93D8), side: BorderSide(color: const Color(0xFFCE93D8).withOpacity(0.4))),
            ),
          ],
        ),
      );
    }

    final q = _questions[_quizIndex];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFFCE93D8).withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                child: Text(q.type, style: const TextStyle(color: Color(0xFFCE93D8), fontSize: 11, fontWeight: FontWeight.w700)),
              ),
              const Spacer(),
              Text('${_quizIndex + 1}/${_questions.length}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFF091824), borderRadius: BorderRadius.circular(12)),
            child: Text(q.prompt, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14, height: 1.6)),
          ),
          const SizedBox(height: 14),
          ...List.generate(q.options.length, (i) {
            final selected = _selectedOption == i;
            final correct = q.answer == i;
            Color border = Colors.white.withOpacity(0.1);
            Color bg = Colors.white.withOpacity(0.03);
            IconData? icon;
            if (_answered && correct) {
              border = const Color(0xFF00E5A0).withOpacity(0.6);
              bg = const Color(0xFF00E5A0).withOpacity(0.1);
              icon = Icons.check_circle_rounded;
            } else if (_answered && selected && !correct) {
              border = const Color(0xFFFF8A80).withOpacity(0.6);
              bg = const Color(0xFFFF8A80).withOpacity(0.1);
              icon = Icons.cancel_rounded;
            } else if (selected) {
              border = const Color(0xFF64B5F6).withOpacity(0.6);
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => _pick(i),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: border)),
                  child: Row(
                    children: [
                      Expanded(child: Text(q.options[i], style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600))),
                      if (icon != null) Icon(icon, size: 20, color: correct ? const Color(0xFF00E5A0) : const Color(0xFFFF8A80)),
                    ],
                  ),
                ),
              ),
            );
          }),
          if (_answered) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFF64B5F6).withOpacity(0.08), borderRadius: BorderRadius.circular(10)),
              child: Text(q.explanation, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13, height: 1.55)),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFCE93D8).withOpacity(0.18), foregroundColor: const Color(0xFFCE93D8), elevation: 0),
                child: Text(_quizIndex < _questions.length - 1 ? 'Next' : 'See result'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _bottomTip() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFF8A65).withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFF8A65).withOpacity(0.22)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.shield_rounded, color: Color(0xFFFF8A65), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'If you clicked a suspicious link or entered info, change your password immediately, enable 2FA, and contact the real service through official channels.',
              style: TextStyle(color: Colors.white.withOpacity(0.84), fontSize: 13, height: 1.55),
            ),
          ),
        ],
      ),
    );
  }

  Widget _textMuted(String t) => Text(t, style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 13, height: 1.55));
}

class _QuizQ {
  final String type;
  final String prompt;
  final List<String> options;
  final int answer;
  final String explanation;
  const _QuizQ({required this.type, required this.prompt, required this.options, required this.answer, required this.explanation});
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Chip({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.06), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withOpacity(0.1))),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFFFFB4A2)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  const _SectionTitle({required this.icon, required this.title, required this.color});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 36, height: 36, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 20)),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700))),
      ],
    );
  }
}

class _RedFlagCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _RedFlagCard({required this.icon, required this.color, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 22)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bg extends StatelessWidget {
  const _Bg();
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)]))),
        Positioned(top: -30, right: -30, child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFFFF8A65).withOpacity(0.14), Colors.transparent])))),
      ],
    );
  }
}



