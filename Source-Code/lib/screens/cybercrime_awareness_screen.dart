import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class CybercrimeAwarenessScreen extends StatefulWidget {
  const CybercrimeAwarenessScreen({super.key});

  @override
  State<CybercrimeAwarenessScreen> createState() => _CybercrimeAwarenessScreenState();
}

class _CybercrimeAwarenessScreenState extends State<CybercrimeAwarenessScreen> {
  final Set<int> _checked = {};
  int _expanded = 0;

  static const _threats = <_Threat>[
    _Threat(
      icon: Icons.phishing_rounded,
      color: Color(0xFFFF8A65),
      title: 'Phishing',
      summary: 'Fake messages or websites that trick you into revealing passwords or payment details.',
      how: 'Attackers impersonate a bank, delivery service, or friend and push you to click a link or enter sensitive info.',
      signs: 'Urgency, misspelled domains, unknown senders, requests for codes/passwords.',
      prevention: 'Verify the sender, type real URLs yourself, never share OTPs, and enable 2FA.',
    ),
    _Threat(
      icon: Icons.gpp_malware_rounded,
      color: Color(0xFFFFB74D),
      title: 'Malware & Ransomware',
      summary: 'Harmful software that damages devices, spies on you, or locks your files for payment.',
      how: 'Delivered through fake downloads, infected attachments, or unsafe apps and websites.',
      signs: 'Slow device, strange pop-ups, unknown apps, renamed or encrypted files.',
      prevention: 'Keep software updated, install apps only from official stores, avoid sketchy attachments, and back up your data.',
    ),
    _Threat(
      icon: Icons.person_off_rounded,
      color: Color(0xFFCE93D8),
      title: 'Identity Theft',
      summary: 'Someone uses your personal information to impersonate you or open accounts.',
      how: 'Collected from data breaches, oversharing, or stolen documents and photos.',
      signs: 'Unexpected bills, unknown accounts, or login alerts you don\'t recognize.',
      prevention: 'Limit what you share, guard documents, use unique passwords, and monitor your accounts.',
    ),
    _Threat(
      icon: Icons.account_balance_wallet_outlined,
      color: Color(0xFF64B5F6),
      title: 'Online Scams & Fraud',
      summary: 'Deceptive schemes to get your money, such as fake investments, prizes, or purchases.',
      how: 'Fake shops, "too good to be true" offers, romance scams, or fake tech support.',
      signs: 'Pressure to pay quickly, unusual payment methods, guarantees of easy money.',
      prevention: 'Research sellers, never pay upfront to strangers, and be skeptical of unrealistic offers.',
    ),
    _Threat(
      icon: Icons.wifi_tethering_error_rounded,
      color: Color(0xFF00B8D4),
      title: 'Public Wi-Fi & Network Attacks',
      summary: 'Interception of your data on insecure networks or lookalike Wi-Fi hotspots.',
      how: 'Attackers set up fake hotspots or snoop on unencrypted public networks.',
      signs: 'Unfamiliar network names, "secured" pages showing warnings, unexpected certificates.',
      prevention: 'Avoid sensitive tasks on public Wi-Fi, use a trusted VPN, and turn off auto-join.',
    ),
    _Threat(
      icon: Icons.vpn_key_off_rounded,
      color: Color(0xFF7FFFD4),
      title: 'Account Takeover & Credential Stuffing',
      summary: 'Hackers break into your accounts using stolen or reused passwords.',
      how: 'Passwords from one site\'s breach are tried across many other services automatically.',
      signs: 'Login alerts from unknown locations, changed settings, locked-out account.',
      prevention: 'Use unique passwords everywhere, a password manager, and two-factor authentication.',
    ),
    _Threat(
      icon: Icons.visibility_off_rounded,
      color: Color(0xFFE1306C),
      title: 'Cyberstalking & Doxxing',
      summary: 'Harassment or publishing your private details, location, or photos online.',
      how: 'Personal info pieced together from social media, public records, or leaked data.',
      signs: 'Repeated unwanted contact, your private info appearing publicly, being tracked.',
      prevention: 'Keep profiles private, hide location, avoid oversharing, block/report abusers, and document evidence.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const checklist = [
      'Use strong, unique passwords + a password manager.',
      'Turn on two-factor authentication everywhere.',
      'Keep your OS, browser, and apps updated.',
      'Think before clicking links or downloading files.',
      'Back up important data regularly.',
      'Limit personal info shared on social media.',
      'Use secure networks / VPN on public Wi-Fi.',
      'Review app permissions and connected devices.',
    ];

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
                          'Cybercrime & Threats',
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
                        const SizedBox(height: 22),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Cybercrime Awareness'),
                        const _SectionTitle(icon: Icons.dangerous_outlined, title: 'What counts as cybercrime?', color: Color(0xFFFF8A65)),
                        const SizedBox(height: 12),
                        _introCard(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.list_alt_rounded, title: 'Common threats (tap to explore)', color: Color(0xFF64B5F6)),
                        const SizedBox(height: 12),
                        ...List.generate(_threats.length, (i) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _ThreatCard(
                                threat: _threats[i],
                                expanded: _expanded == i,
                                onTap: () => setState(() => _expanded = _expanded == i ? -1 : i),
                              ),
                            )),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.shield_rounded, title: 'Core prevention methods', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 12),
                        _preventionCard(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.checklist_rounded, title: 'Personal safety checklist', color: Color(0xFF7FFFD4)),
                        const SizedBox(height: 10),
                        _textMuted('Tap each habit you already practice.'),
                        const SizedBox(height: 12),
                        _checklist(checklist),
                        const SizedBox(height: 20),
                        _reportCard(),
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
          colors: [Color(0xFF3D1F2A), Color(0xFF102A3A)],
        ),
        border: Border.all(color: const Color(0xFFFF8A65).withOpacity(0.26)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFFFF8A65).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.shield_rounded, color: Color(0xFFFF8A65), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Know the Threats.\nStay Protected.', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Cybercrime covers any crime targeting devices, accounts, or personal data. Understanding the common threats is the first step to preventing them.',
            style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _introCard() {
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
            'Most online attacks rely on tricking people or exploiting weak habits — not on complex hacking. Attackers aim to steal your identity, money, or data, or to disrupt your devices.',
            style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14, height: 1.65),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _Chip(label: 'Steal data', color: Color(0xFFFF8A65)),
              _Chip(label: 'Steal money', color: Color(0xFFFFB74D)),
              _Chip(label: 'Impersonate you', color: Color(0xFFCE93D8)),
              _Chip(label: 'Disrupt devices', color: Color(0xFF64B5F6)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _preventionCard() {
    const items = <MapEntry<String, String>>[
      MapEntry('Update regularly', 'Install OS, browser, and app updates — they patch known security holes.'),
      MapEntry('Lock down accounts', 'Unique passwords + 2FA stop most account takeovers.'),
      MapEntry('Verify before trusting', 'Check senders, URLs, and requests before clicking or paying.'),
      MapEntry('Back up your data', 'Keep offline or cloud copies so ransomware or loss can\'t wipe everything.'),
      MapEntry('Share less', 'The less personal info online, the less attackers can misuse.'),
      MapEntry('Use secure connections', 'Prefer HTTPS and a trusted VPN on public Wi-Fi.'),
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.2)),
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          return Padding(
            padding: EdgeInsets.only(bottom: i == items.length - 1 ? 0 : 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.verified_user_rounded, color: Color(0xFF00E5A0), size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.key, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(item.value, style: TextStyle(color: Colors.white.withOpacity(0.66), fontSize: 13, height: 1.5)),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _checklist(List<String> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        children: [
          ...List.generate(items.length, (i) {
            final on = _checked.contains(i);
            return InkWell(
              onTap: () => setState(() => on ? _checked.remove(i) : _checked.add(i)),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 22,
                      height: 22,
                      margin: const EdgeInsets.only(top: 1),
                      decoration: BoxDecoration(
                        color: on ? const Color(0xFF00E5A0).withOpacity(0.18) : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: on ? const Color(0xFF00E5A0) : Colors.white24, width: 1.5),
                      ),
                      child: on ? const Icon(Icons.check_rounded, size: 15, color: Color(0xFF00E5A0)) : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        items[i],
                        style: TextStyle(
                          color: on ? Colors.white.withOpacity(0.9) : Colors.white70,
                          fontSize: 13.5,
                          height: 1.45,
                          decoration: on ? TextDecoration.lineThrough : TextDecoration.none,
                          decorationColor: Colors.white38,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: _checked.length / items.length,
                    minHeight: 7,
                    backgroundColor: Colors.white.withOpacity(0.08),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00E5A0)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text('${_checked.length}/${items.length}', style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 12, fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _reportCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF64B5F6).withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.report_rounded, color: Color(0xFF64B5F6), size: 22),
              SizedBox(width: 10),
              Text('If you\'re targeted', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          _bullet('Stop communicating and don\'t pay or share codes.'),
          _bullet('Change affected passwords and enable 2FA.'),
          _bullet('Report the account/message on the platform and to your bank if money is involved.'),
          _bullet('Keep evidence (screenshots, messages) and contact local cybercrime authorities.'),
        ],
      ),
    );
  }

  Widget _bullet(String t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(padding: EdgeInsets.only(top: 7), child: Icon(Icons.circle, size: 6, color: Color(0xFF64B5F6))),
          const SizedBox(width: 10),
          Expanded(child: Text(t, style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 13, height: 1.5))),
        ],
      ),
    );
  }

  Widget _textMuted(String t) => Text(t, style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 13, height: 1.5));
}

class _Threat {
  final IconData icon;
  final Color color;
  final String title;
  final String summary;
  final String how;
  final String signs;
  final String prevention;
  const _Threat({
    required this.icon,
    required this.color,
    required this.title,
    required this.summary,
    required this.how,
    required this.signs,
    required this.prevention,
  });
}

class _ThreatCard extends StatelessWidget {
  final _Threat threat;
  final bool expanded;
  final VoidCallback onTap;
  const _ThreatCard({required this.threat, required this.expanded, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = threat.color;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: expanded ? c.withOpacity(0.08) : const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: expanded ? c.withOpacity(0.4) : Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(color: c.withOpacity(0.14), borderRadius: BorderRadius.circular(14)),
                  child: Icon(threat.icon, color: c, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(threat.title, style: const TextStyle(color: Colors.white, fontSize: 15.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(threat.summary, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 12.5, height: 1.45)),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: Colors.white54),
              ],
            ),
          ),
          if (expanded) ...[
            const SizedBox(height: 14),
            const Divider(height: 1, color: Colors.white12),
            const SizedBox(height: 14),
            _detail('How it happens', threat.how, c),
            const SizedBox(height: 10),
            _detail('Warning signs', threat.signs, const Color(0xFFFFB74D)),
            const SizedBox(height: 10),
            _detail('Prevention', threat.prevention, const Color(0xFF00E5A0)),
          ],
        ],
      ),
    );
  }

  Widget _detail(String label, String text, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: TextStyle(color: color, fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 0.8)),
        const SizedBox(height: 4),
        Text(text, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.55)),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip({required this.label, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.25))),
      child: Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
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

class _Bg extends StatelessWidget {
  const _Bg();
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)]))),
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFFFF8A65).withOpacity(0.13), Colors.transparent])))),
      ],
    );
  }
}


