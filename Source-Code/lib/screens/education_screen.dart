import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07131F),
      body: Stack(
        children: [
          const _EduBackground(),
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
                          'Privacy Education',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5A0).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
                        ),
                        child: const Text(
                          'BEGINNER',
                          style: TextStyle(
                            color: Color(0xFF7FFFD4),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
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
                        const _HeroCard(),
                        const SizedBox(height: 24),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Digital Privacy Basics'),
                        const _SectionHeader(
                          icon: Icons.privacy_tip_rounded,
                          title: 'What Is Digital Privacy?',
                          color: Color(0xFF00E5A0),
                        ),
                        const SizedBox(height: 12),
                        const _InfoCard(
                          text:
                              'Digital privacy is your right to control how your personal information is collected, used, and shared online. Every app, website, and device you use can gather data about you — from your location and contacts to your browsing habits.',
                          highlight:
                              'Good digital privacy means deciding who gets access to your data, when, and why.',
                        ),
                        const SizedBox(height: 12),
                        const Row(
                          children: [
                            Expanded(
                              child: _MiniFact(
                                icon: Icons.visibility_off_rounded,
                                label: 'Your data is valuable',
                                color: Color(0xFF00B8D4),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: _MiniFact(
                                icon: Icons.tune_rounded,
                                label: 'You can control it',
                                color: Color(0xFF7FFFD4),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        const _SectionHeader(
                          icon: Icons.person_shield_rounded,
                          title: 'Protecting Personal Information',
                          color: Color(0xFF64B5F6),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Personal information includes your name, address, phone number, passwords, photos, and financial details. Keep it safe with these habits:',
                          style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 14, height: 1.6),
                        ),
                        const SizedBox(height: 14),
                        const _TipTile(
                          number: '01',
                          title: 'Use strong, unique passwords',
                          description: 'Create long passwords with letters, numbers, and symbols. Use a different password for every account.',
                          icon: Icons.password_rounded,
                          color: Color(0xFF64B5F6),
                        ),
                        const SizedBox(height: 10),
                        const _TipTile(
                          number: '02',
                          title: 'Turn on two-factor authentication',
                          description: 'Add a second verification step so only you can access your accounts, even if a password leaks.',
                          icon: Icons.verified_user_rounded,
                          color: Color(0xFF00E5A0),
                        ),
                        const SizedBox(height: 10),
                        const _TipTile(
                          number: '03',
                          title: 'Limit what you share',
                          description: 'Think before posting personal details on social media. Avoid sharing your location, phone number, or travel plans publicly.',
                          icon: Icons.share_outlined,
                          color: Color(0xFFFFB74D),
                        ),
                        const SizedBox(height: 10),
                        const _TipTile(
                          number: '04',
                          title: 'Review app permissions',
                          description: 'Only grant apps the access they truly need. Remove permissions for camera, mic, or location when not required.',
                          icon: Icons.admin_panel_settings_rounded,
                          color: Color(0xFFCE93D8),
                        ),
                        const SizedBox(height: 28),
                        const _SectionHeader(
                          icon: Icons.security_rounded,
                          title: 'Online Security Essentials',
                          color: Color(0xFFFF8A65),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Online security protects your devices and data from threats like hackers, malware, and scams.',
                          style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 14, height: 1.6),
                        ),
                        const SizedBox(height: 14),
                        const _SecurityCard(
                          icon: Icons.system_update_rounded,
                          title: 'Keep software updated',
                          description: 'Updates fix security flaws. Enable automatic updates for your device and apps.',
                          color: Color(0xFF00E5A0),
                        ),
                        const SizedBox(height: 10),
                        const _SecurityCard(
                          icon: Icons.wifi_lock_rounded,
                          title: 'Use secure networks',
                          description: 'Avoid sensitive tasks on public Wi-Fi. Use a trusted network or a VPN when possible.',
                          color: Color(0xFF00B8D4),
                        ),
                        const SizedBox(height: 10),
                        const _SecurityCard(
                          icon: Icons.phishing_rounded,
                          title: 'Watch for phishing',
                          description: 'Don\'t click suspicious links or attachments. Verify the sender before sharing information.',
                          color: Color(0xFFFF8A65),
                        ),
                        const SizedBox(height: 10),
                        const _SecurityCard(
                          icon: Icons.backup_rounded,
                          title: 'Back up important data',
                          description: 'Regular backups protect you from data loss due to theft, damage, or ransomware.',
                          color: Color(0xFFFFD54F),
                        ),
                        const SizedBox(height: 28),
                        const _SectionHeader(
                          icon: Icons.checklist_rounded,
                          title: 'Quick Do\'s & Don\'ts',
                          color: Color(0xFF7FFFD4),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F2230),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withOpacity(0.06)),
                          ),
                          child: const Column(
                            children: [
                              _DoDontRow(isDo: true, text: 'Use a password manager and enable 2FA.'),
                              SizedBox(height: 12),
                              _DoDontRow(isDo: true, text: 'Lock your devices with a PIN, fingerprint, or face ID.'),
                              SizedBox(height: 12),
                              _DoDontRow(isDo: true, text: 'Check website URLs before entering personal data.'),
                              SizedBox(height: 12),
                              _DoDontRow(isDo: false, text: 'Don\'t reuse the same password across sites.'),
                              SizedBox(height: 12),
                              _DoDontRow(isDo: false, text: 'Don\'t open links from unknown messages or emails.'),
                              SizedBox(height: 12),
                              _DoDontRow(isDo: false, text: 'Don\'t ignore software and security updates.'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF00E5A0).withOpacity(0.18),
                                const Color(0xFF00B8D4).withOpacity(0.10),
                              ],
                            ),
                            border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
                          ),
                          child: Column(
                            children: [
                              const Icon(Icons.shield_rounded, color: Color(0xFF00E5A0), size: 36),
                              const SizedBox(height: 12),
                              const Text(
                                'Stay Safe, Stay Private',
                                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Small habits make a big difference. Protecting your privacy is an everyday practice, not a one-time task.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13, height: 1.6),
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
}

class _EduBackground extends StatelessWidget {
  const _EduBackground();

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
          top: -60,
          right: -40,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [const Color(0xFF00E5A0).withOpacity(0.14), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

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
          colors: [Color(0xFF0F3A3A), Color(0xFF102A40)],
        ),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.22)),
        boxShadow: [
          BoxShadow(color: const Color(0xFF00E5A0).withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF00E5A0).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.school_rounded, color: Color(0xFF00E5A0), size: 28),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Learn the Basics',
                      style: TextStyle(color: Color(0xFF7FFFD4), fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Digital Privacy &\nOnline Security',
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800, height: 1.2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Understand how to protect your personal information and stay safe in the digital world with practical, easy-to-follow guidance.',
            style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  const _SectionHeader({required this.icon, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String text;
  final String highlight;
  const _InfoCard({required this.text, required this.highlight});

  @override
  Widget build(BuildContext context) {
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
          Text(text, style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 14, height: 1.7)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF00E5A0).withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.18)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lightbulb_rounded, color: Color(0xFF7FFFD4), size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    highlight,
                    style: const TextStyle(color: Color(0xFFD7FFF1), fontSize: 13, height: 1.55, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniFact extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _MiniFact({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.18)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _TipTile extends StatelessWidget {
  final String number;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  const _TipTile({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(number, style: TextStyle(color: color.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                    const SizedBox(width: 8),
                    Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700))),
                  ],
                ),
                const SizedBox(height: 6),
                Text(description, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SecurityCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  const _SecurityCard({required this.icon, required this.title, required this.description, required this.color});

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
          Icon(icon, color: color, size: 24),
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

class _DoDontRow extends StatelessWidget {
  final bool isDo;
  final String text;
  const _DoDontRow({required this.isDo, required this.text});

  @override
  Widget build(BuildContext context) {
    final color = isDo ? const Color(0xFF00E5A0) : const Color(0xFFFF8A80);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(color: color.withOpacity(0.14), shape: BoxShape.circle),
          child: Icon(isDo ? Icons.check_rounded : Icons.close_rounded, color: color, size: 15),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.5)),
        ),
      ],
    );
  }
}


