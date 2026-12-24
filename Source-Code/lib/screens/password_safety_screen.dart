import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class PasswordSafetyScreen extends StatefulWidget {
  const PasswordSafetyScreen({super.key});

  @override
  State<PasswordSafetyScreen> createState() => _PasswordSafetyScreenState();
}

class _PasswordSafetyScreenState extends State<PasswordSafetyScreen> {
  bool _length = true;
  bool _upperLower = true;
  bool _number = true;
  bool _symbol = true;
  bool _unique = true;
  bool _noPersonal = true;
  String _sample = '';

  static const _words = [
    'River', 'Mango', 'Orbit', 'Sunny', 'Cobalt', 'Piano', 'Tiger', 'Maple',
    'Nova', 'Coral', 'Echo', 'Pixel', 'Comet', 'Lemon', 'Atlas', 'Willow',
  ];
  static const _symbols = ['!', '@', '#', '%', '*', '?'];

  @override
  void initState() {
    super.initState();
    _generateSample();
  }

  void _generateSample() {
    final r = Random();
    final w1 = _words[r.nextInt(_words.length)];
    final w2 = _words[r.nextInt(_words.length)];
    final n = 10 + r.nextInt(89);
    final s = _symbols[r.nextInt(_symbols.length)];
    final mid = _upperLower ? w2 : w2.toLowerCase();
    final numPart = _number ? '$n' : '';
    final symPart = _symbol ? s : '';
    final base = _length ? '$w1$symPart$mid$numPart${_words[r.nextInt(_words.length)]}' : '$w1$numPart';
    setState(() {
      _sample = base;
    });
  }

  int get _score {
    int s = 0;
    if (_length) s++;
    if (_upperLower) s++;
    if (_number) s++;
    if (_symbol) s++;
    if (_unique) s++;
    if (_noPersonal) s++;
    return s;
  }

  String get _strengthLabel {
    if (_score <= 2) return 'Weak';
    if (_score <= 4) return 'Fair';
    if (_score <= 5) return 'Strong';
    return 'Very Strong';
  }

  Color get _strengthColor {
    if (_score <= 2) return const Color(0xFFFF8A80);
    if (_score <= 4) return const Color(0xFFFFB74D);
    if (_score <= 5) return const Color(0xFF64B5F6);
    return const Color(0xFF00E5A0);
  }

  double get _strengthValue => _score / 6.0;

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
                          'Password Safety',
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
                        _Hero(),
                        const SizedBox(height: 18),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Password Safety'),
                        _safetyNote(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.tune_rounded, title: 'Password Recipe Builder', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 8),
                        Text(
                          'Turn on good practices to see how they affect password strength. This uses a sample password — never your real one.',
                          style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 13, height: 1.55),
                        ),
                        const SizedBox(height: 14),
                        _builderCard(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.lightbulb_outline_rounded, title: 'Strong Password Practices', color: Color(0xFF64B5F6)),
                        const SizedBox(height: 12),
                        const _PracticeTile(
                          icon: Icons.straighten_rounded,
                          color: Color(0xFF00E5A0),
                          title: 'Make it long',
                          description: 'Aim for at least 12–16 characters. Length is one of the biggest factors in strength.',
                        ),
                        const SizedBox(height: 10),
                        const _PracticeTile(
                          icon: Icons.shuffle_rounded,
                          color: Color(0xFF64B5F6),
                          title: 'Mix character types',
                          description: 'Combine uppercase, lowercase, numbers, and symbols to make guessing harder.',
                        ),
                        const SizedBox(height: 10),
                        const _PracticeTile(
                          icon: Icons.block_rounded,
                          color: Color(0xFFFFB74D),
                          title: 'Avoid personal info',
                          description: 'Don\'t use your name, birthday, phone number, pet\'s name, or common words like "password123".',
                        ),
                        const SizedBox(height: 10),
                        const _PracticeTile(
                          icon: Icons.fingerprint_rounded,
                          color: Color(0xFFCE93D8),
                          title: 'Use a unique password everywhere',
                          description: 'Never reuse passwords. If one account is breached, others stay safe.',
                        ),
                        const SizedBox(height: 10),
                        const _PracticeTile(
                          icon: Icons.vpn_key_rounded,
                          color: Color(0xFF7FFFD4),
                          title: 'Try a passphrase',
                          description: 'A passphrase like "River!Mango7Sky" is long, memorable, and hard to crack.',
                        ),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.security_rounded, title: 'Extra Protection', color: Color(0xFFFF8A65)),
                        const SizedBox(height: 12),
                        _extraCard(
                          icon: Icons.verified_user_rounded,
                          color: const Color(0xFF00E5A0),
                          title: 'Enable two-factor authentication (2FA)',
                          description: '2FA adds a second check (like a code or fingerprint) so your account stays protected even if a password is stolen.',
                        ),
                        const SizedBox(height: 10),
                        _extraCard(
                          icon: Icons.lock_clock_rounded,
                          color: const Color(0xFF64B5F6),
                          title: 'Use a password manager',
                          description: 'A password manager creates and stores strong, unique passwords for you so you don\'t have to remember them all.',
                        ),
                        const SizedBox(height: 10),
                        _extraCard(
                          icon: Icons.update_rounded,
                          color: const Color(0xFFFFB74D),
                          title: 'Change passwords after a breach',
                          description: 'If a service reports a leak or you notice suspicious activity, change that password right away.',
                        ),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F2230),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: const Color(0xFFFF8A65).withOpacity(0.25)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.cancel_outlined, color: Color(0xFFFF8A80), size: 22),
                                  SizedBox(width: 10),
                                  Text('Avoid these mistakes', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                                ],
                              ),
                              const SizedBox(height: 14),
                              _bad('Using "123456", "password", or "qwerty"'),
                              _bad('Reusing the same password on multiple sites'),
                              _bad('Sharing passwords in messages or notes'),
                              _bad('Using your name, birthday, or phone number'),
                              _bad('Saving passwords on shared/public devices'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.16), const Color(0xFF00B8D4).withOpacity(0.08)]),
                            border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
                          ),
                          child: Column(
                            children: [
                              const Icon(Icons.shield_rounded, color: Color(0xFF00E5A0), size: 32),
                              const SizedBox(height: 10),
                              const Text('Strong password = strong protection', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 8),
                              Text(
                                'A good password is long, unique, and private. Pair it with 2FA for the best defense.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13, height: 1.6),
                              ),
                            ],
                          ),
                        ),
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

  Widget _safetyNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF64B5F6).withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.22)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline_rounded, color: Color(0xFF64B5F6), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'For your safety, this tool never asks for your real password. It only shows examples and tips.',
              style: TextStyle(color: Colors.white.withOpacity(0.82), fontSize: 13, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _builderCard() {
    final color = _strengthColor;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('Example password (not yours)', style: TextStyle(color: Colors.white60, fontSize: 12, fontWeight: FontWeight.w600)),
              ),
              TextButton.icon(
                onPressed: _generateSample,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('New example'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF7FFFD4),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF091824),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _sample,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Icon(Icons.lock_rounded, color: color, size: 20),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: _strengthValue,
                    minHeight: 8,
                    backgroundColor: Colors.white.withOpacity(0.08),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(_strengthLabel, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _check('At least 12 characters long', _length, (v) => setState(() { _length = v; _generateSample(); })),
          _check('Mix of upper & lower case', _upperLower, (v) => setState(() { _upperLower = v; _generateSample(); })),
          _check('Includes numbers', _number, (v) => setState(() { _number = v; _generateSample(); })),
          _check('Includes a symbol (!@#%)', _symbol, (v) => setState(() { _symbol = v; _generateSample(); })),
          _check('Unique (not reused)', _unique, (v) => setState(() => _unique = v)),
          _check('No personal info (name/birthday)', _noPersonal, (v) => setState(() => _noPersonal = v)),
        ],
      ),
    );
  }

  Widget _check(String label, bool value, ValueChanged<bool> onChanged) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: value ? const Color(0xFF00E5A0).withOpacity(0.18) : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: value ? const Color(0xFF00E5A0) : Colors.white24,
                  width: 1.5,
                ),
              ),
              child: value
                  ? const Icon(Icons.check_rounded, size: 15, color: Color(0xFF00E5A0))
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: value ? Colors.white.withOpacity(0.9) : Colors.white54,
                  fontSize: 13.5,
                  fontWeight: value ? FontWeight.w500 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _extraCard({required IconData icon, required Color color, required String title, required String description}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(description, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bad(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.close_rounded, color: Color(0xFFFF8A80), size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 13, height: 1.45))),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF123A5A), Color(0xFF0E2D2A)],
        ),
        border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF64B5F6).withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.password_rounded, color: Color(0xFF64B5F6), size: 28),
          ),
          const SizedBox(height: 14),
          const Text(
            'Build Strong Passwords',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2),
          ),
          const SizedBox(height: 10),
          Text(
            'Learn what makes a password hard to crack and how to protect your accounts with smart habits.',
            style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 14, height: 1.6),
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
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)],
            ),
          ),
        ),
        Positioned(
          top: -50,
          right: -30,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(colors: [const Color(0xFF64B5F6).withOpacity(0.14), Colors.transparent]),
            ),
          ),
        ),
      ],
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
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700))),
      ],
    );
  }
}

class _PracticeTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  const _PracticeTile({required this.icon, required this.color, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(description, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


