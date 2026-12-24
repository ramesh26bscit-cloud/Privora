import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class TwoFactorGuideScreen extends StatefulWidget {
  const TwoFactorGuideScreen({super.key});

  @override
  State<TwoFactorGuideScreen> createState() => _TwoFactorGuideScreenState();
}

class _TwoFactorGuideScreenState extends State<TwoFactorGuideScreen> {
  int _step = 0;
  final Set<int> _checked = {};

  final _steps = const [
    _StepData(
      icon: Icons.login_rounded,
      title: 'Sign in as usual',
      detail: 'You enter your username and password on a trusted app or website.',
      color: Color(0xFF64B5F6),
    ),
    _StepData(
      icon: Icons.verified_user_rounded,
      title: 'Extra check appears',
      detail: 'The service asks for a second proof that it’s really you (a code, prompt, or key).',
      color: Color(0xFF00B8D4),
    ),
    _StepData(
      icon: Icons.phonelink_lock_rounded,
      title: 'Confirm it’s you',
      detail: 'You approve the login using something you have (phone/key) or something you are (fingerprint).',
      color: Color(0xFF00E5A0),
    ),
    _StepData(
      icon: Icons.shield_rounded,
      title: 'Access granted safely',
      detail: 'Only after both steps succeed do you get in. A stolen password alone is not enough.',
      color: Color(0xFF7FFFD4),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final current = _steps[_step];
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
                          'Two-Factor Authentication',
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
                        const CompleteLessonButton(lessonId: 'Two-Factor Guide'),
                        const _SectionTitle(icon: Icons.help_outline_rounded, title: 'What is 2FA?', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 12),
                        _infoCard(),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.touch_app_rounded, title: 'How it works (interactive)', color: Color(0xFF64B5F6)),
                        const SizedBox(height: 10),
                        Text(
                          'Tap a step to see what happens during a secure login.',
                          style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 13, height: 1.5),
                        ),
                        const SizedBox(height: 14),
                        _stepper(),
                        const SizedBox(height: 14),
                        _stepDetail(current),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.lock_person_rounded, title: 'Why it matters', color: Color(0xFFFFB74D)),
                        const SizedBox(height: 12),
                        const _WhyCard(
                          icon: Icons.password_rounded,
                          color: Color(0xFFFF8A65),
                          title: 'Passwords can be stolen',
                          description: 'Leaks, phishing, and guessing attacks happen. 2FA blocks attackers who only have your password.',
                        ),
                        const SizedBox(height: 10),
                        const _WhyCard(
                          icon: Icons.person_off_rounded,
                          color: Color(0xFF00E5A0),
                          title: 'Stops unauthorized access',
                          description: 'Even if someone knows your password, they can\'t log in without your second factor.',
                        ),
                        const SizedBox(height: 10),
                        const _WhyCard(
                          icon: Icons.notifications_active_rounded,
                          color: Color(0xFF64B5F6),
                          title: 'Alerts you to suspicious logins',
                          description: 'A surprise code or approval request is a warning that someone else tried to access your account.',
                        ),
                        const SizedBox(height: 10),
                        const _WhyCard(
                          icon: Icons.account_balance_wallet_rounded,
                          color: Color(0xFFCE93D8),
                          title: 'Protects what matters most',
                          description: 'Email, banking, social media, and cloud storage hold your identity and personal data — 2FA keeps them safer.',
                        ),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.key_rounded, title: 'Common 2FA methods', color: Color(0xFF7FFFD4)),
                        const SizedBox(height: 12),
                        const _MethodCard(
                          icon: Icons.sms_rounded,
                          color: Color(0xFF64B5F6),
                          title: 'Text message (SMS) code',
                          description: 'A one-time code is sent to your phone. Easy to use, but better than password-only.',
                          tag: 'Good',
                        ),
                        const SizedBox(height: 10),
                        const _MethodCard(
                          icon: Icons.apps_rounded,
                          color: Color(0xFF00E5A0),
                          title: 'Authenticator app',
                          description: 'Apps like an authenticator generate time-based codes on your device. Safer than SMS.',
                          tag: 'Better',
                        ),
                        const SizedBox(height: 10),
                        const _MethodCard(
                          icon: Icons.fingerprint_rounded,
                          color: Color(0xFFFFB74D),
                          title: 'Biometrics / security key',
                          description: 'Fingerprint, face, or a physical security key gives strong protection against phishing.',
                          tag: 'Best',
                        ),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.checklist_rounded, title: 'Turn on 2FA checklist', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 10),
                        Text(
                          'Tap items as you plan to secure your accounts.',
                          style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 13, height: 1.5),
                        ),
                        const SizedBox(height: 12),
                        _checklistCard(),
                        const SizedBox(height: 20),
                        _safetyTip(),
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
          colors: [Color(0xFF123A5A), Color(0xFF0F2A2A)],
        ),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF00E5A0).withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.phonelink_lock_rounded, color: Color(0xFF00E5A0), size: 28),
          ),
          const SizedBox(height: 14),
          const Text(
            'Double Lock for\nYour Accounts',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2),
          ),
          const SizedBox(height: 10),
          Text(
            'Two-factor authentication (2FA) adds a second lock to your account so you stay protected even if your password is stolen.',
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
            '2FA means you need two different proofs to sign in:',
            style: TextStyle(color: Colors.white.withOpacity(0.86), fontSize: 14, height: 1.6, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          _factorRow(Icons.key_rounded, const Color(0xFF64B5F6), 'Something you know', 'Your password or PIN'),
          const SizedBox(height: 10),
          _factorRow(Icons.smartphone_rounded, const Color(0xFF00E5A0), 'Something you have', 'Your phone, app code, or security key'),
          const SizedBox(height: 10),
          _factorRow(Icons.fingerprint_rounded, const Color(0xFFFFB74D), 'Something you are', 'Your fingerprint or face'),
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
                    'Think of it like a door with two locks: a thief needs both keys, not just one.',
                    style: TextStyle(color: Color(0xFFD7FFF1), fontSize: 13, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _factorRow(IconData icon, Color color, String title, String subtitle) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _stepper() {
    return Row(
      children: List.generate(_steps.length, (i) {
        final active = i == _step;
        final done = i < _step;
        final color = _steps[i].color;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _step = i),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: active ? 46 : 38,
                  height: active ? 46 : 38,
                  decoration: BoxDecoration(
                    color: active || done ? color.withOpacity(0.18) : Colors.white.withOpacity(0.05),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: active ? color : done ? color.withOpacity(0.5) : Colors.white12,
                      width: active ? 2 : 1,
                    ),
                    boxShadow: active ? [BoxShadow(color: color.withOpacity(0.25), blurRadius: 12)] : [],
                  ),
                  child: Icon(_steps[i].icon, color: active || done ? color : Colors.white38, size: active ? 22 : 18),
                ),
                const SizedBox(height: 8),
                Text(
                  'Step ${i + 1}',
                  style: TextStyle(
                    color: active ? color : Colors.white38,
                    fontSize: 11,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _stepDetail(_StepData step) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: Container(
        key: ValueKey(_step),
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF0F2230),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: step.color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(step.icon, color: step.color, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(step.title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                ),
                Text('${_step + 1}/4', style: TextStyle(color: step.color, fontSize: 12, fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 10),
            Text(step.detail, style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 14, height: 1.6)),
            const SizedBox(height: 14),
            Row(
              children: [
                TextButton(
                  onPressed: _step > 0 ? () => setState(() => _step--) : null,
                  child: const Text('Back'),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _step < _steps.length - 1 ? () => setState(() => _step++) : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: step.color.withOpacity(0.18),
                    foregroundColor: step.color,
                    elevation: 0,
                    side: BorderSide(color: step.color.withOpacity(0.35)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(_step < _steps.length - 1 ? 'Next step' : 'Done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _checklistCard() {
    final items = const [
      'Turn on 2FA for your email account',
      'Turn on 2FA for banking/finance apps',
      'Turn on 2FA for social media accounts',
      'Use an authenticator app when available',
      'Save backup/recovery codes in a safe place',
      'Never share one-time codes with anyone',
    ];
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
          const SizedBox(height: 8),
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

  Widget _safetyTip() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFB74D).withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFB74D).withOpacity(0.22)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFFFFB74D), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Never share your 2FA codes or approval prompts. Real support teams will never ask for them.',
              style: TextStyle(color: Colors.white.withOpacity(0.84), fontSize: 13, height: 1.55),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepData {
  final IconData icon;
  final String title;
  final String detail;
  final Color color;
  const _StepData({required this.icon, required this.title, required this.detail, required this.color});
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
          top: 120,
          right: -50,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.12), Colors.transparent]),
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

class _WhyCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  const _WhyCard({required this.icon, required this.color, required this.title, required this.description});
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

class _MethodCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final String tag;
  const _MethodCard({required this.icon, required this.color, required this.title, required this.description, required this.tag});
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
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                      child: Text(tag, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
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


