import 'package:flutter/material.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  int _selected = 0;
  int? _open;

  static const _tabs = ['Privacy Guidance', 'Cybersecurity', 'Contact Support'];

  static const _faqs = <List<_Faq>>[
    [
      _Faq(q: 'Does this app collect my personal information?', a: 'No. The app has no login, no sign-up form, and does not ask for your name, email, phone number, location, contacts, or passwords. All guides and examples are built into the app.'),
      _Faq(q: 'Is my quiz progress saved or shared?', a: 'No. Lesson completions, quiz scores, and achievements are kept only in temporary in-memory state while the app is open. They are not written to storage or sent to any server, and reset when you close the app.'),
      _Faq(q: 'What does "digital footprint" mean?', a: 'It is the trail of data left by your online activity — both what you actively post and what is collected passively, such as cookies, search history, location, and app activity. You can shrink it by sharing less, tightening privacy settings, and deleting old accounts or posts.'),
      _Faq(q: 'How do I protect personal info like my phone number or address?', a: 'Share it only when necessary, use privacy settings to limit who can see it, avoid posting travel plans or documents publicly, and remove exposed details from old posts or data-broker sites.'),
      _Faq(q: 'How should I manage app permissions?', a: 'Grant only what an app truly needs, choose "While using the app" or "Ask every time" for location/camera/microphone, and review permissions regularly in your phone settings. Remove apps you no longer use.'),
      _Faq(q: 'Are the passwords or codes in this app real?', a: 'No. Any passwords shown are randomly generated sample strings for practice only. Never enter your real password, PIN, or 2FA code into this app or any educational tool.'),
    ],
    [
      _Faq(q: 'What are the fastest ways to secure my smartphone?', a: 'Use a strong PIN or biometric screen lock, set auto-lock to 30–60 seconds, install OS and app updates promptly, and only install apps from official stores. Enable "Find My Device" in case it is lost.'),
      _Faq(q: 'How can I spot a phishing or scam message?', a: 'Watch for urgency or threats, too-good-to-be-true offers, misspelled sender domains or links, requests for passwords/2FA codes/gift cards, and unexpected attachments. Stop, don\'t click, and verify through an official app or number.'),
      _Faq(q: 'Why are software updates important?', a: 'Updates patch security flaws that attackers already know about. Delaying them leaves your device and apps exposed. Turn on automatic OS and app updates whenever possible.'),
      _Faq(q: 'Is public Wi-Fi safe to use?', a: 'Treat it as untrusted. Avoid banking or sensitive logins without a reputable VPN, confirm HTTPS, turn off auto-join and file sharing, or just use mobile data instead.'),
      _Faq(q: 'What is two-factor authentication (2FA)?', a: '2FA adds a second proof of identity (an authenticator code, security key, or biometric prompt) on top of your password. Turn it on for email, banking, and social accounts, and never share a 2FA code with anyone.'),
      _Faq(q: 'What should I do if I think my account was compromised?', a: 'Change the password from a trusted device, revoke active sessions, enable 2FA, check recovery email/phone settings, and alert your bank or provider if money or sensitive data may be involved.'),
    ],
  ];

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
                      const Expanded(child: Text('FAQ & Support', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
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
                          onTap: () => setState(() { _selected = i; _open = null; }),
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
                        if (_selected == 2) ..._supportTab() else ..._faqTab(),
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
          Container(width: 52, height: 52, decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.15), borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.help_outline_rounded, color: Color(0xFF00E5A0), size: 28)),
          const SizedBox(height: 14),
          const Text('Frequently Asked Questions', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text('Clear answers about privacy, everyday cybersecurity, and where to get help.', style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }

  List<Widget> _faqTab() {
    final list = _faqs[_selected];
    return [
      Text(_selected == 0 ? 'Privacy guidance' : 'Cybersecurity information', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      ...List.generate(list.length, (i) {
        final open = _open == i;
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _FaqCard(faq: list[i], open: open, onTap: () => setState(() => _open = open ? null : i)),
        );
      }),
    ];
  }

  List<Widget> _supportTab() {
    return [
      const _TextCard(text: 'This app is an offline educational tool. It has no support inbox, does not collect messages, and cannot receive or respond to personal reports. For real incidents, use the official channels below.'),
      const SizedBox(height: 16),
      const Text('Where to get real help', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      const _SupportTile(icon: Icons.account_balance_rounded, color: Color(0xFF64B5F6), title: 'Your bank or payment provider', detail: 'For unauthorized transactions, compromised cards, or payment fraud — use the official number on your card or banking app.'),
      const _SupportTile(icon: Icons.gpp_good_outlined, color: Color(0xFF00E5A0), title: 'Platform security & recovery', detail: 'For hacked email, social, or cloud accounts, use each provider\'s official "Help / Account Recovery" or "Report a problem" page.'),
      const _SupportTile(icon: Icons.local_police_outlined, color: Color(0xFFFF8A65), title: 'Local law enforcement / cybercrime unit', detail: 'For identity theft, extortion, stalking, or significant financial loss, report to your local police or national cybercrime reporting center.'),
      const _SupportTile(icon: Icons.report_gmailerrorred_outlined, color: Color(0xFFCE93D8), title: 'Report phishing & malicious sites', detail: 'Report suspicious messages to your email provider and to your country\'s anti-phishing or CERT reporting service.'),
      const SizedBox(height: 16),
      _goldenCard(),
    ];
  }

  Widget _goldenCard() {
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
          const Row(children: [Icon(Icons.verified_user_outlined, color: Color(0xFF7FFFD4), size: 20), SizedBox(width: 10), Text('Staying safe when seeking help', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700))]),
          const SizedBox(height: 10),
          Text('Never give your password, PIN, or 2FA code to anyone claiming to be "support". Always reach out using a number or website you look up yourself — not a link from an unexpected message.', style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.6)),
        ],
      ),
    );
  }
}

class _Faq {
  final String q;
  final String a;
  const _Faq({required this.q, required this.a});
}

class _FaqCard extends StatelessWidget {
  final _Faq faq;
  final bool open;
  final VoidCallback onTap;
  const _FaqCard({required this.faq, required this.open, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: open ? const Color(0xFF00E5A0).withOpacity(0.35) : Colors.white.withOpacity(0.06))),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(faq.q, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700, height: 1.4))),
                  Icon(open ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: const Color(0xFF7FFFD4)),
                ],
              ),
              if (open) ...[
                const SizedBox(height: 10),
                Text(faq.a, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13, height: 1.6)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SupportTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _SupportTile({required this.icon, required this.color, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withOpacity(0.22))),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 21)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
              const SizedBox(height: 5),
              Text(detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
            ])),
          ],
        ),
      ),
    );
  }
}

class _TextCard extends StatelessWidget {
  final String text;
  const _TextCard({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))), child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13.5, height: 1.65)));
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
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.13), Colors.transparent])))),
      ],
    );
  }
}
