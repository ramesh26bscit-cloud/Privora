import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const _updated = 'December 2026';

  static const _sections = <_PolicySection>[
    _PolicySection(
      icon: Icons.info_outline_rounded,
      color: Color(0xFF00E5A0),
      title: 'About this app',
      paragraphs: [
        'Digital Privacy is an educational app that teaches safe online habits through guides, checklists, and practice quizzes. This page explains what information the app handles and how it is treated.',
        'The app is designed to work entirely on your device without requiring an account, login, or internet connection.',
      ],
    ),
    _PolicySection(
      icon: Icons.no_accounts_rounded,
      color: Color(0xFF64B5F6),
      title: 'Information we collect',
      paragraphs: [
        'We do not collect or store personal information such as your name, email address, phone number, location, contacts, photos, or passwords.',
        'There is no sign-up form, no profile, and no real password, PIN, or two-factor code entry anywhere in the app. Passwords shown in examples are randomly generated sample strings for learning only.',
      ],
    ),
    _PolicySection(
      icon: Icons.memory_outlined,
      color: Color(0xFFFFB74D),
      title: 'Data stored on your device',
      paragraphs: [
        'Your progress on checklists, quizzes, and saved tips is kept only in the app\'s temporary in-memory state while the app is open. It is not written to device storage and is cleared when you close or restart the app.',
        'The "Tip of the Day" is selected from a fixed list using your device\'s current date; the date is used only to choose which tip to display and is not sent anywhere.',
      ],
    ),
    _PolicySection(
      icon: Icons.wifi_off_rounded,
      color: Color(0xFFCE93D8),
      title: 'Network access & third parties',
      paragraphs: [
        'The app does not send your data to any server and contains no analytics, advertising SDKs, trackers, or third-party data collection.',
        'External links are never opened automatically. Educational content is bundled inside the app, so no browsing activity is transmitted by the app itself.',
      ],
    ),
    _PolicySection(
      icon: Icons.tune_rounded,
      color: Color(0xFFFF8A65),
      title: 'Permissions',
      paragraphs: [
        'The app does not request access to your camera, microphone, location, contacts, storage, or notifications.',
        'If a future version adds optional features requiring permissions, we will explain why and ask for your consent before accessing anything.',
      ],
    ),
    _PolicySection(
      icon: Icons.lock_outline_rounded,
      color: Color(0xFF00B8D4),
      title: 'How information is handled & protected',
      paragraphs: [
        'Because no personal data is collected or transmitted, there is no personal data to share, sell, rent, or retain on our servers.',
        'The app follows a privacy-by-design approach: share less, collect nothing unnecessary, and keep educational examples free of real credentials or sensitive details.',
      ],
    ),
    _PolicySection(
      icon: Icons.help_outline_rounded,
      color: Color(0xFF7C9CFF),
      title: 'Changes & your choices',
      paragraphs: [
        'This policy may be updated when the app changes. The "Last updated" date at the top of this page will reflect any revision.',
        'You can use the app freely without providing any information, and you can remove it at any time. Nothing is left behind on your device once it is uninstalled.',
      ],
    ),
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
                      const Expanded(child: Text('Privacy Policy', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _hero(),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.1), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.3))),
                          child: const Row(
                            children: [
                              Icon(Icons.verified_user_outlined, color: Color(0xFF7FFFD4), size: 22),
                              SizedBox(width: 12),
                              Expanded(child: Text('No account. No tracking. No personal data collected.', style: TextStyle(color: Color(0xFF7FFFD4), fontSize: 14.5, fontWeight: FontWeight.w700, height: 1.4))),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        ..._sections.map((s) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _SectionCard(section: s),
                            )),
                        const SizedBox(height: 4),
                        Text('Last updated: $_updated', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
                        const SizedBox(height: 6),
                        const Text('Digital Privacy — Educational app', style: TextStyle(color: Colors.white30, fontSize: 12)),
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
            child: const Icon(Icons.privacy_tip_outlined, color: Color(0xFF00E5A0), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Your Privacy Matters', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text('Plain-language details about what this application collects and how it handles information.', style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final _PolicySection section;
  const _SectionCard({required this.section});
  @override
  Widget build(BuildContext context) {
    final c = section.color;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(18), border: Border.all(color: c.withOpacity(0.2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 40, height: 40, decoration: BoxDecoration(color: c.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(section.icon, color: c, size: 21)),
              const SizedBox(width: 12),
              Expanded(child: Text(section.title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700))),
            ],
          ),
          const SizedBox(height: 12),
          ...section.paragraphs.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(p, style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13.5, height: 1.65)),
              )),
        ],
      ),
    );
  }
}

class _PolicySection {
  final IconData icon;
  final Color color;
  final String title;
  final List<String> paragraphs;
  const _PolicySection({required this.icon, required this.color, required this.title, required this.paragraphs});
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
