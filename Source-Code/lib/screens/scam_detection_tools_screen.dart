import 'package:flutter/material.dart';
import '../state/progress_store.dart';

class ScamDetectionToolsScreen extends StatefulWidget {
  const ScamDetectionToolsScreen({super.key});

  @override
  State<ScamDetectionToolsScreen> createState() => _ScamDetectionToolsScreenState();
}

class _ScamDetectionToolsScreenState extends State<ScamDetectionToolsScreen> {
  int _selected = 0;
  final Set<int> _checked = {};
  int _score = 0;
  int _correct = 0;
  int? _picked;
  bool _revealed = false;

  static const _tabs = ['Red Flags', 'Scam Detector', 'Practice'];

  static const _flags = <_Flag>[
    _Flag(icon: Icons.timer_outlined, color: Color(0xFFFF5252), title: 'Urgency & pressure', detail: '"Act now or your account will be closed!" Scammers rush you so you don\'t stop to think or verify.'),
    _Flag(icon: Icons.card_giftcard_outlined, color: Color(0xFFFFB74D), title: 'Too good to be true', detail: 'Unexpected prizes, lottery winnings, or huge discounts you never entered. If it feels unbelievable, it usually is.'),
    _Flag(icon: Icons.link_off_rounded, color: Color(0xFF64B5F6), title: 'Suspicious links & senders', detail: 'Odd/misspelled domains, shortened links, or an email address that only looks like a real company.'),
    _Flag(icon: Icons.request_quote_outlined, color: Color(0xFFCE93D8), title: 'Requests for money or secrets', detail: 'Asking for passwords, 2FA codes, gift cards, wire transfers, or payment to "verify" an account.'),
    _Flag(icon: Icons.person_off_outlined, color: Color(0xFFFF8A65), title: 'Impersonation & strange tone', detail: 'A "friend" or "bank" messaging from a new number with unusual grammar, generic greetings, or emotional stories.'),
    _Flag(icon: Icons.attach_file_rounded, color: Color(0xFF00E5A0), title: 'Unexpected attachments', detail: 'Unsolicited invoices, "delivery notices", or documents in .exe, .zip, or macro-enabled formats.'),
  ];

  static const _signals = <_Signal>[
    _Signal(text: 'Message creates urgency or threats', suspicious: true),
    _Signal(text: 'Asks for a password, PIN, or 2FA code', suspicious: true),
    _Signal(text: 'Sender address or link looks slightly off', suspicious: true),
    _Signal(text: 'Requests gift cards, crypto, or wire transfer', suspicious: true),
    _Signal(text: 'Unexpected prize or too-good-to-be-true offer', suspicious: true),
    _Signal(text: 'Unexpected attachment or shortened link', suspicious: true),
    _Signal(text: 'You were expecting this message from a known contact', suspicious: false),
    _Signal(text: 'You can verify it independently via official app or site', suspicious: false),
  ];

  static const _scenarios = <_Scenario>[
    _Scenario(
      channel: 'SMS text message',
      from: 'BankAlert-Verify <+1-555-0199>',
      body: 'URGENT: Your account will be suspended in 30 minutes. Reply with your full card number and the 2FA code we just sent to keep access.',
      options: ['Legitimate', 'Likely scam'],
      answer: 1,
      explain: 'Threats + tight deadline + request for card number and 2FA code are classic scam indicators. Contact your bank through its official app or number instead.',
    ),
    _Scenario(
      channel: 'Email',
      from: 'Delivery Service <track@delivry-update.example>',
      body: 'We could not deliver your parcel. Open the attached invoice.zip to confirm your address and pay a small redelivery fee.',
      options: ['Legitimate', 'Likely scam'],
      answer: 1,
      explain: 'Misspelled sender domain, unexpected .zip attachment, and a fee request are red flags. Check the carrier using the tracking number on their official site.',
    ),
    _Scenario(
      channel: 'Direct message',
      from: 'Alex (new number)',
      body: 'Hey! I am stuck abroad and my wallet was stolen. Can you send me a gift card? I will pay you back as soon as I get home.',
      options: ['Legitimate', 'Likely scam'],
      answer: 1,
      explain: 'Impersonation from a new number + emotional emergency + gift-card request is a common friend-in-trouble scam. Verify by calling the person\'s known number.',
    ),
    _Scenario(
      channel: 'Email',
      from: 'Your Utility <billing@utility-co.example>',
      body: 'Hello Jordan, your statement for September is ready. Sign in to your account at the official utility portal to view it. No action is required.',
      options: ['Legitimate', 'Likely scam'],
      answer: 0,
      explain: 'No urgency, no request for secrets or money, and it directs you to the official account portal rather than a suspicious link. Still verify by navigating to the site yourself.',
    ),
  ];

  int get _suspiciousCount => _checked.where((i) => _signals[i].suspicious).length;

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
                      IconButton(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
                      const SizedBox(width: 4),
                      const Expanded(child: Text('Scam Detection Tools', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _tabs.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        final on = i == _selected;
                        return GestureDetector(
                          onTap: () => setState(() => _selected = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: on ? const Color(0xFF00E5A0).withOpacity(0.18) : Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: on ? const Color(0xFF00E5A0).withOpacity(0.6) : Colors.white.withOpacity(0.08)),
                            ),
                            child: Text(_tabs[i], style: TextStyle(color: on ? const Color(0xFF7FFFD4) : Colors.white60, fontSize: 13, fontWeight: on ? FontWeight.w700 : FontWeight.w500)),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _hero(),
                        const SizedBox(height: 18),
                        if (_selected == 0) ..._redFlagsTab(),
                        if (_selected == 1) ..._detectorTab(),
                        if (_selected == 2) ..._practiceTab(),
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
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF3A1530), Color(0xFF102A40)]),
        border: Border.all(color: const Color(0xFFFF8A65).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFFFF8A65).withOpacity(0.16), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.track_changes_rounded, color: Color(0xFFFF8A65), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Spot Scams Before They Trap You', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text('Learn the warning signs, check a suspicious message against a checklist, and practice on realistic examples.', style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }

  List<Widget> _redFlagsTab() {
    return [
      const _TextCard(text: 'Fraud indicators often appear together. One alone is not proof, but multiple signs mean you should stop, slow down, and verify independently.'),
      const SizedBox(height: 16),
      const Text('Common fraud indicators', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      ..._flags.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _FlagCard(flag: f),
          )),
      const SizedBox(height: 14),
      _rememberCard(),
    ];
  }

  List<Widget> _detectorTab() {
    final suspicious = _suspiciousCount;
    final level = suspicious >= 4 ? 'High risk — likely scam' : suspicious >= 2 ? 'Be careful — verify independently' : 'Low risk — stay alert';
    final levelColor = suspicious >= 4 ? const Color(0xFFFF5252) : suspicious >= 2 ? const Color(0xFFFFB74D) : const Color(0xFF00E5A0);
    return [
      _TextCard(text: 'Tick every signal that matches the message or call you received. This educational tool helps you slow down and spot patterns — it does not analyze real content.'),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(18), border: Border.all(color: levelColor.withOpacity(0.4))),
        child: Row(
          children: [
            Container(width: 46, height: 46, decoration: BoxDecoration(color: levelColor.withOpacity(0.14), borderRadius: BorderRadius.circular(14)), child: Icon(Icons.gpp_maybe_outlined, color: levelColor, size: 24)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(level, style: TextStyle(color: levelColor, fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text('$suspicious red flag${suspicious == 1 ? '' : 's'} selected', style: const TextStyle(color: Colors.white60, fontSize: 12.5)),
            ])),
          ],
        ),
      ),
      const SizedBox(height: 16),
      const Text('Checklist signals', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      ...List.generate(_signals.length, (i) {
        final s = _signals[i];
        final on = _checked.contains(i);
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: InkWell(
            onTap: () => setState(() => on ? _checked.remove(i) : _checked.add(i)),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: on ? (s.suspicious ? const Color(0xFFFF5252).withOpacity(0.1) : const Color(0xFF00E5A0).withOpacity(0.08)) : const Color(0xFF0F2230), borderRadius: BorderRadius.circular(14), border: Border.all(color: on ? (s.suspicious ? const Color(0xFFFF5252).withOpacity(0.4) : const Color(0xFF00E5A0).withOpacity(0.35)) : Colors.white.withOpacity(0.06))),
              child: Row(
                children: [
                  Icon(on ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded, color: on ? (s.suspicious ? const Color(0xFFFF5252) : const Color(0xFF00E5A0)) : Colors.white24, size: 22),
                  const SizedBox(width: 12),
                  Expanded(child: Text(s.text, style: const TextStyle(color: Colors.white, fontSize: 13.5, height: 1.45))),
                ],
              ),
            ),
          ),
        );
      }),
      const SizedBox(height: 6),
      Align(alignment: Alignment.centerRight, child: TextButton.icon(onPressed: () => setState(() => _checked.clear()), icon: const Icon(Icons.refresh_rounded, size: 16), label: const Text('Reset checklist'))),
      const SizedBox(height: 8),
      _rememberCard(),
    ];
  }

  List<Widget> _practiceTab() {
    final s = _scenarios[_score];
    return [
      _TextCard(text: 'Decide whether each example is legitimate or a likely scam, then see the explanation. Practice builds the habit of pausing before you act.'),
      const SizedBox(height: 16),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Scenario ${_score + 1} of ${_scenarios.length}', style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 13, fontWeight: FontWeight.w700)),
          Text('Answer: ${_revealed ? (s.answer == 1 ? 'Likely scam' : 'Legitimate') : 'Not revealed'}', style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 12.5)),
        ],
      ),
      const SizedBox(height: 10),
      _messageCard(s),
      const SizedBox(height: 16),
      ...List.generate(s.options.length, (i) {
        final correct = i == s.answer;
        final chosen = _picked == i;
        Color border = Colors.white.withOpacity(0.08);
        Color bg = const Color(0xFF0F2230);
        if (_revealed && correct) { border = const Color(0xFF00E5A0).withOpacity(0.6); bg = const Color(0xFF00E5A0).withOpacity(0.12); }
        else if (_revealed && chosen && !correct) { border = const Color(0xFFFF5252).withOpacity(0.6); bg = const Color(0xFFFF5252).withOpacity(0.1); }
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: InkWell(
            onTap: _revealed ? null : () => setState(() { _picked = i; _revealed = true; if (i == s.answer) _correct++; if (_score == _scenarios.length - 1) ProgressScope.of(context).recordQuiz('Scam Practice', (_correct / _scenarios.length * 100).round()); }),
            borderRadius: BorderRadius.circular(14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14), border: Border.all(color: border)),
              child: Row(
                children: [
                  Expanded(child: Text(s.options[i], style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600))),
                  if (_revealed && correct) const Icon(Icons.check_circle_rounded, color: Color(0xFF00E5A0)),
                  if (_revealed && chosen && !correct) const Icon(Icons.cancel_rounded, color: Color(0xFFFF5252)),
                ],
              ),
            ),
          ),
        );
      }),
      if (_revealed) ...[
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF00B8D4).withOpacity(0.3))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF7FFFD4), size: 19), SizedBox(width: 8), Text('Why', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700))]),
            const SizedBox(height: 8),
            Text(s.explain, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.6)),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(onPressed: _score == 0 ? null : () => setState(() { _score--; _picked = null; _revealed = false; }), child: const Text('Previous')),
                ElevatedButton.icon(
                  onPressed: () => setState(() {
                    _score = (_score + 1) % _scenarios.length;
                    if (_score == 0) _correct = 0;
                    _picked = null;
                    _revealed = false;
                  }),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 17),
                  label: Text(_score == _scenarios.length - 1 ? 'Restart' : 'Next scenario'),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00E5A0), foregroundColor: const Color(0xFF07131F), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                ),
              ],
            ),
          ]),
        ),
      ],
      const SizedBox(height: 14),
      _rememberCard(),
    ];
  }

  Widget _messageCard(_Scenario s) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(0.07))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.12), borderRadius: BorderRadius.circular(8)), child: Text(s.channel, style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 11.5, fontWeight: FontWeight.w700))),
            const SizedBox(width: 8),
            Expanded(child: Text(s.from, style: const TextStyle(color: Colors.white54, fontSize: 12), overflow: TextOverflow.ellipsis)),
          ]),
          const SizedBox(height: 14),
          Text(s.body, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }

  Widget _rememberCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.14), const Color(0xFF00B8D4).withOpacity(0.08)]),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(children: [Icon(Icons.verified_user_outlined, color: Color(0xFF7FFFD4), size: 20), SizedBox(width: 10), Text('Golden rule', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700))]),
          const SizedBox(height: 10),
          Text('Stop, don\'t click or reply, and verify through an official app, website, or phone number you look up yourself. Never share passwords, 2FA codes, or payment details because of an unexpected message.', style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.6)),
        ],
      ),
    );
  }
}

class _Flag {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _Flag({required this.icon, required this.color, required this.title, required this.detail});
}

class _FlagCard extends StatelessWidget {
  final _Flag flag;
  const _FlagCard({required this.flag});
  @override
  Widget build(BuildContext context) {
    final c = flag.color;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: c.withOpacity(0.22))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: c.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(flag.icon, color: c, size: 21)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(flag.title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
            const SizedBox(height: 5),
            Text(flag.detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
          ])),
        ],
      ),
    );
  }
}

class _Signal {
  final String text;
  final bool suspicious;
  const _Signal({required this.text, required this.suspicious});
}

class _Scenario {
  final String channel;
  final String from;
  final String body;
  final List<String> options;
  final int answer;
  final String explain;
  const _Scenario({required this.channel, required this.from, required this.body, required this.options, required this.answer, required this.explain});
}

class _TextCard extends StatelessWidget {
  final String text;
  const _TextCard({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13.5, height: 1.65)),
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
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFFFF8A65).withOpacity(0.14), Colors.transparent])))),
      ],
    );
  }
}


