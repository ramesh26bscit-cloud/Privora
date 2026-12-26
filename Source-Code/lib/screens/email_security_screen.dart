import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class EmailSecurityScreen extends StatefulWidget {
  const EmailSecurityScreen({super.key});

  @override
  State<EmailSecurityScreen> createState() => _EmailSecurityScreenState();
}

class _EmailSecurityScreenState extends State<EmailSecurityScreen> {
  int _selected = 0;
  final Map<int, Set<int>> _done = {};

  static const _tabs = ['Email Protection', 'Suspicious Attachments', 'Account Security'];

  static const _sections = <List<_Item>>[
    [
      _Item(icon: Icons.verified_user_outlined, color: Color(0xFF00E5A0), title: 'Use a strong, unique email password', detail: 'Your email is the key to resetting other accounts. Use a long unique password and never reuse it elsewhere.'),
      _Item(icon: Icons.two_wheeler_rounded, color: Color(0xFF64B5F6), title: 'Enable two-factor authentication', detail: 'Add 2FA (authenticator app preferred) so a stolen password alone cannot open your inbox.'),
      _Item(icon: Icons.person_off_rounded, color: Color(0xFFFF8A65), title: 'Spot phishing & spoofed senders', detail: 'Check the full sender address, not just the display name. Be wary of urgency, threats, or requests for codes.'),
      _Item(icon: Icons.link_off_rounded, color: Color(0xFFFFB74D), title: 'Hover before clicking links', detail: 'Preview the real URL first. Type important site addresses yourself instead of trusting email links.'),
      _Item(icon: Icons.https_rounded, color: Color(0xFF00B8D4), title: 'Guard your inbox privacy', detail: 'Avoid sharing your email publicly. Use aliases for sign-ups and don\'t forward sensitive personal information.'),
    ],
    [
      _Item(icon: Icons.attach_file_rounded, color: Color(0xFFFF8A65), title: 'Don\'t open unexpected attachments', detail: 'Unsolicited invoices, receipts, or "documents" are common malware delivery tricks — even from familiar names.'),
      _Item(icon: Icons.description_outlined, color: Color(0xFFFFB74D), title: 'Watch risky file types', detail: 'Be cautious with .exe, .zip, .rar, .js, .vbs, and macro-enabled Office files (.docm, .xlsm).'),
      _Item(icon: Icons.question_mark_rounded, color: Color(0xFF64B5F6), title: 'Verify before opening', detail: 'Confirm with the sender through another channel if an attachment is unexpected or the message feels off.'),
      _Item(icon: Icons.qr_code_scanner_rounded, color: Color(0xFF00E5A0), title: 'Scan with security software', detail: 'Keep antivirus and email spam/phishing filters on; let built-in scanners check attachments before download.'),
      _Item(icon: Icons.cloud_off_rounded, color: Color(0xFFCE93D8), title: 'Never enable unknown macros', detail: 'Malicious Office macros can install malware. Only enable content from verified, trusted sources.'),
    ],
    [
      _Item(icon: Icons.key_rounded, color: Color(0xFF00E5A0), title: 'Unique passwords + password manager', detail: 'If one site is breached, unique passwords keep your other accounts — especially email — safe.'),
      _Item(icon: Icons.notifications_active_rounded, color: Color(0xFF64B5F6), title: 'Turn on login & recovery alerts', detail: 'Get notified of new sign-ins and password changes so you can react quickly to suspicious activity.'),
      _Item(icon: Icons.phonelink_lock_rounded, color: Color(0xFF00B8D4), title: 'Secure recovery options', detail: 'Keep your recovery phone/email up to date and never share verification codes with anyone.'),
      _Item(icon: Icons.devices_other_rounded, color: Color(0xFFFFB74D), title: 'Review active sessions & devices', detail: 'Periodically sign out of unknown devices and apps connected to your email account.'),
      _Item(icon: Icons.system_update_rounded, color: Color(0xFFCE93D8), title: 'Keep devices & apps updated', detail: 'Updates patch security holes that attackers use to compromise accounts and steal credentials.'),
    ],
  ];

  Set<int> _doneFor(int tab) => _done.putIfAbsent(tab, () => <int>{});

  @override
  Widget build(BuildContext context) {
    final items = _sections[_selected];
    final done = _doneFor(_selected);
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
                          'Email & Account Security',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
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
                            child: Text(
                              _tabs[i],
                              style: TextStyle(
                                color: on ? const Color(0xFF7FFFD4) : Colors.white60,
                                fontSize: 12.5,
                                fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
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
                        const SizedBox(height: 20),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Email & Account Security'),
                        _progressCard(items.length, done.length),
                        const SizedBox(height: 16),
                        ...List.generate(items.length, (i) {
                          final isDone = done.contains(i);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _TipTile(
                              item: items[i],
                              done: isDone,
                              onTap: () => setState(() => isDone ? done.remove(i) : done.add(i)),
                            ),
                          );
                        }),
                        const SizedBox(height: 14),
                        _warningCard(),
                        const SizedBox(height: 14),
                        _redFlagsCard(),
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
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0F3A3A), Color(0xFF102A40)]),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.mail_lock_rounded, color: Color(0xFF00E5A0), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Lock Down Your Inbox', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Your email connects to your bank, social, and work accounts. Protect it from phishing, infected attachments, and takeover with these habits.',
            style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _progressCard(int total, int doneCount) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your checklist', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Tap each tip you practice', style: TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Text('$doneCount/$total', style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 15, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }

  Widget _warningCard() {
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
          const Icon(Icons.warning_amber_rounded, color: Color(0xFFFF8A65), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'If you opened a suspicious attachment or clicked a link: disconnect from the internet, change affected passwords from a clean device, enable 2FA, run a security scan, and contact your provider/bank if needed.',
              style: TextStyle(color: Colors.white.withOpacity(0.84), fontSize: 13, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _redFlagsCard() {
    const flags = [
      'Unknown sender or odd/misspelled email address',
      'Urgent threats ("account will be closed in 24h")',
      'Requests for passwords, OTPs, or payment',
      'Unexpected attachments or shortened links',
      'Poor spelling, odd logos, or too-good-to-be-true offers',
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.flag_outlined, color: Color(0xFFFFB74D), size: 20),
              SizedBox(width: 10),
              Text('Email red flags', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          ...flags.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(padding: EdgeInsets.only(top: 6), child: Icon(Icons.circle, size: 6, color: Color(0xFFFF8A65))),
                    const SizedBox(width: 10),
                    Expanded(child: Text(f, style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 13, height: 1.45))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _TipTile extends StatelessWidget {
  final _Item item;
  final bool done;
  final VoidCallback onTap;
  const _TipTile({required this.item, required this.done, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = item.color;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: done ? c.withOpacity(0.08) : const Color(0xFF0F2230),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: done ? c.withOpacity(0.35) : Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: c.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
              child: Icon(item.icon, color: c, size: 21),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            decoration: done ? TextDecoration.lineThrough : TextDecoration.none,
                            decorationColor: Colors.white38,
                          ),
                        ),
                      ),
                      Icon(done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: done ? c : Colors.white24, size: 20),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(item.detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Item {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _Item({required this.icon, required this.color, required this.title, required this.detail});
}

class _Bg extends StatelessWidget {
  const _Bg();
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)]))),
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.13), Colors.transparent])))),
      ],
    );
  }
}


