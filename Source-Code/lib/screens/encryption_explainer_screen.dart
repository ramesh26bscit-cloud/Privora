import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class EncryptionExplainerScreen extends StatefulWidget {
  const EncryptionExplainerScreen({super.key});

  @override
  State<EncryptionExplainerScreen> createState() => _EncryptionExplainerScreenState();
}

class _EncryptionExplainerScreenState extends State<EncryptionExplainerScreen> {
  int _demoStep = 0;

  static const _demo = <_DemoStep>[
    _DemoStep(
      icon: Icons.description_outlined,
      color: Color(0xFF64B5F6),
      title: '1. Plain text (readable)',
      sample: 'Hello, my bank PIN is 4821',
      detail: 'Your original message or file is in plain text — anyone who sees it can read it.',
    ),
    _DemoStep(
      icon: Icons.key_rounded,
      color: Color(0xFFFFB74D),
      title: '2. Encryption key',
      sample: 'Secret Key: K7#mQ2!p',
      detail: 'A secret key (or paired public/private keys) scrambles the data. Only the right key can reverse it.',
    ),
    _DemoStep(
      icon: Icons.lock_rounded,
      color: Color(0xFF00E5A0),
      title: '3. Cipher text (scrambled)',
      sample: 'X9@qL2#vR8!zP4%kM1&wE6',
      detail: 'The encrypted data looks like random characters. Interceptors cannot read it without the key.',
    ),
    _DemoStep(
      icon: Icons.lock_open_rounded,
      color: Color(0xFF7FFFD4),
      title: '4. Decryption',
      sample: 'Hello, my bank PIN is 4821',
      detail: 'The intended recipient uses the matching key to turn it back into readable plain text.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final step = _demo[_demoStep];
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
                          'How Encryption Protects You',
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
                        const CompleteLessonButton(lessonId: 'Encryption Explainer'),
                        const _SectionTitle(icon: Icons.help_outline_rounded, title: 'What is encryption?', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 12),
                        _infoCard(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.touch_app_rounded, title: 'See how it works', color: Color(0xFF64B5F6)),
                        const SizedBox(height: 8),
                        Text('Tap a step to follow a message from plain text to scrambled and back.', style: TextStyle(color: Colors.white.withOpacity(0.66), fontSize: 13, height: 1.5)),
                        const SizedBox(height: 14),
                        _stepDots(),
                        const SizedBox(height: 14),
                        _demoCard(step),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.shield_rounded, title: 'How it protects personal info', color: Color(0xFF00B8D4)),
                        const SizedBox(height: 12),
                        const _ProtectCard(
                          icon: Icons.chat_bubble_outline_rounded,
                          color: Color(0xFF25D366),
                          title: 'Private messages',
                          detail: 'End-to-end encryption means only you and the recipient can read your chats — not even the app provider.',
                        ),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          icon: Icons.payment_rounded,
                          color: Color(0xFF64B5F6),
                          title: 'Payments & banking',
                          detail: 'HTTPS/TLS encrypts your card numbers and login details while they travel between your device and the bank.',
                        ),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          icon: Icons.folder_shared_outlined,
                          color: Color(0xFFFFB74D),
                          title: 'Stored files & backups',
                          detail: 'Device encryption and encrypted cloud backups protect documents and photos if a device is lost or stolen.',
                        ),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          icon: Icons.password_rounded,
                          color: Color(0xFFCE93D8),
                          title: 'Saved passwords',
                          detail: 'Password managers and websites hash and encrypt stored passwords so a data breach doesn\'t reveal them.',
                        ),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.compare_arrows_rounded, title: 'Common types of encryption', color: Color(0xFF7FFFD4)),
                        const SizedBox(height: 12),
                        const _TypeCard(
                          icon: Icons.sync_alt_rounded,
                          color: Color(0xFF64B5F6),
                          title: 'Symmetric encryption',
                          detail: 'One shared secret key locks and unlocks data. Fast and common for files and device storage.',
                        ),
                        const SizedBox(height: 10),
                        const _TypeCard(
                          icon: Icons.public_rounded,
                          color: Color(0xFF00E5A0),
                          title: 'Asymmetric (public-key) encryption',
                          detail: 'Uses a public key to lock and a private key to unlock. Powers HTTPS, secure messaging, and digital signatures.',
                        ),
                        const SizedBox(height: 10),
                        const _TypeCard(
                          icon: Icons.task_alt_rounded,
                          color: Color(0xFFFFB74D),
                          title: 'Hashing (one-way)',
                          detail: 'Turns passwords into fixed fingerprints that can\'t be reversed, so stored passwords stay protected.',
                        ),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.checklist_rounded, title: 'What encryption does NOT do', color: Color(0xFFFF8A65)),
                        const SizedBox(height: 12),
                        _limitsCard(),
                        const SizedBox(height: 20),
                        _bottomCard(),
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
          colors: [Color(0xFF0F3A3A), Color(0xFF102A40)],
        ),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.enhanced_encryption_rounded, color: Color(0xFF00E5A0), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Turn Data Into\nUnreadable Code', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Encryption scrambles your personal and confidential information so that only authorized people with the right key can read it.',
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
            'Encryption converts readable data (plain text) into scrambled data (cipher text) using a mathematical formula and a secret key. Even if a hacker intercepts or steals the data, it looks like meaningless noise without the key.',
            style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14, height: 1.65),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF00E5A0).withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.18)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_rounded, color: Color(0xFF7FFFD4), size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Think of it as locking your valuables in a safe: the information can travel or be stored anywhere, but only the key holder can open it.',
                    style: TextStyle(color: Color(0xFFD7FFF1), fontSize: 13, height: 1.55),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepDots() {
    return Row(
      children: List.generate(_demo.length, (i) {
        final active = i == _demoStep;
        final c = _demo[i].color;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _demoStep = i),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: active ? c : i < _demoStep ? c.withOpacity(0.45) : Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${i + 1}',
                  style: TextStyle(color: active ? c : Colors.white38, fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _demoCard(_DemoStep step) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: Container(
        key: ValueKey(_demoStep),
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF0F2230),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: step.color.withOpacity(0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: step.color.withOpacity(0.14), borderRadius: BorderRadius.circular(11)),
                  child: Icon(step.icon, color: step.color, size: 21),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(step.title, style: const TextStyle(color: Colors.white, fontSize: 15.5, fontWeight: FontWeight.w700))),
                Text('${_demoStep + 1}/4', style: TextStyle(color: step.color, fontSize: 12, fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF091824),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: step.color.withOpacity(0.22)),
              ),
              child: Text(
                step.sample,
                style: TextStyle(
                  color: step.color,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'monospace',
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(step.detail, style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13, height: 1.6)),
            const SizedBox(height: 14),
            Row(
              children: [
                TextButton(
                  onPressed: _demoStep > 0 ? () => setState(() => _demoStep--) : null,
                  child: const Text('Back'),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _demoStep < _demo.length - 1 ? () => setState(() => _demoStep++) : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: step.color.withOpacity(0.18),
                    foregroundColor: step.color,
                    elevation: 0,
                    side: BorderSide(color: step.color.withOpacity(0.35)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(_demoStep < _demo.length - 1 ? 'Next' : 'Done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _limitsCard() {
    const limits = [
      'It does not protect a weak or stolen password — use strong passwords + 2FA.',
      'It does not stop phishing — never hand your data or codes to attackers.',
      'It does not hide metadata like who you talked to or when, in all cases.',
      'It needs proper key management: losing the key can mean losing access.',
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFFF8A65).withOpacity(0.25)),
      ),
      child: Column(
        children: limits
            .map((t) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Icon(Icons.info_outline_rounded, color: Color(0xFFFF8A65), size: 16),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(t, style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 13, height: 1.5))),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget _bottomCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.16), const Color(0xFF00B8D4).withOpacity(0.08)]),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
      ),
      child: Column(
        children: [
          const Icon(Icons.verified_user_rounded, color: Color(0xFF00E5A0), size: 32),
          const SizedBox(height: 10),
          const Text('Practical takeaways', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(
            'Look for HTTPS/padlock on sensitive sites, use encrypted messaging, enable device encryption and encrypted backups, and protect your keys with strong passwords and 2FA.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 13, height: 1.6),
          ),
        ],
      ),
    );
  }
}

class _DemoStep {
  final IconData icon;
  final Color color;
  final String title;
  final String sample;
  final String detail;
  const _DemoStep({required this.icon, required this.color, required this.title, required this.sample, required this.detail});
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

class _ProtectCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _ProtectCard({required this.icon, required this.color, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 44, height: 44, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 22)),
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

class _TypeCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _TypeCard({required this.icon, required this.color, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.5)),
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
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.14), Colors.transparent])))),
      ],
    );
  }
}


