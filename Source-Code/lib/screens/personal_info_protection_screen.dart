import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class PersonalInfoProtectionScreen extends StatelessWidget {
  const PersonalInfoProtectionScreen({super.key});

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
                          'Personal Info Protection',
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
                        const CompleteLessonButton(lessonId: 'Personal Info Protection'),
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF123A5A), Color(0xFF0F2A2A)],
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
                                child: const Icon(Icons.person_shield_rounded, color: Color(0xFF64B5F6), size: 28),
                              ),
                              const SizedBox(height: 14),
                              const Text(
                                'Protect What Matters Most',
                                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Your name, phone number, address, photos, and personal documents can reveal more than you think. Learn how to keep them safe online.',
                                style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 14, height: 1.6),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        const _SectionLabel(icon: Icons.badge_outlined, title: 'Your Name', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          color: Color(0xFF00E5A0),
                          intro: 'Your full name can be used to find your other accounts, profiles, and public records.',
                          tips: [
                            'Use a nickname or first name only on public profiles when possible.',
                            'Avoid posting your full name together with your birthday or location.',
                            'Search your name occasionally to see what information is publicly visible.',
                            'Ask websites to remove your name from public listings when you can.',
                          ],
                        ),
                        const SizedBox(height: 22),
                        const _SectionLabel(icon: Icons.phone_android_rounded, title: 'Phone Number', color: Color(0xFF00B8D4)),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          color: Color(0xFF00B8D4),
                          intro: 'Your phone number is tied to your identity and can be used for scams, spam, or account takeovers.',
                          tips: [
                            'Don\'t post your phone number on public social media or forums.',
                            'Be cautious about who you share it with in messages or online forms.',
                            'Use app privacy settings to hide your number from strangers.',
                            'Ignore calls/texts asking for codes or personal details; verify the sender first.',
                          ],
                        ),
                        const SizedBox(height: 22),
                        const _SectionLabel(icon: Icons.home_outlined, title: 'Home Address', color: Color(0xFFFFB74D)),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          color: Color(0xFFFFB74D),
                          intro: 'Your address reveals where you live and can put your safety and privacy at risk.',
                          tips: [
                            'Never share your home address in public posts, comments, or bios.',
                            'Turn off location tagging when posting photos from home.',
                            'Only enter your address on trusted, secure websites (look for https).',
                            'Use delivery lockers or work address when appropriate for online purchases.',
                          ],
                        ),
                        const SizedBox(height: 22),
                        const _SectionLabel(icon: Icons.photo_library_outlined, title: 'Photos', color: Color(0xFFCE93D8)),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          color: Color(0xFFCE93D8),
                          intro: 'Photos can expose faces, locations, documents, and personal moments you didn\'t mean to share.',
                          tips: [
                            'Check photos for hidden details like street signs, IDs, or school names before posting.',
                            'Review who can see your photos and albums in social app settings.',
                            'Disable location metadata (EXIF) when sharing photos publicly.',
                            'Be careful with photos of children or family members; get consent before sharing.',
                            'Avoid sending sensitive photos over unsecured chats or unknown platforms.',
                          ],
                        ),
                        const SizedBox(height: 22),
                        const _SectionLabel(icon: Icons.description_outlined, title: 'Personal Documents', color: Color(0xFFFF8A65)),
                        const SizedBox(height: 10),
                        const _ProtectCard(
                          color: Color(0xFFFF8A65),
                          intro: 'IDs, passports, certificates, and financial documents can be used for identity theft if leaked.',
                          tips: [
                            'Never upload documents to untrusted websites or share them in public chats.',
                            'Store digital copies in a secure, encrypted folder or trusted cloud with 2FA.',
                            'When sharing is required, send only what\'s needed and redact sensitive numbers.',
                            'Password-protect sensitive PDF files before sending.',
                            'Delete shared document copies from devices and chats when no longer needed.',
                          ],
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
                                  Icon(Icons.warning_amber_rounded, color: Color(0xFFFFB74D), size: 22),
                                  SizedBox(width: 10),
                                  Text('If your info is exposed', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _ActionRow(text: 'Change passwords and enable 2FA on affected accounts.'),
                              const SizedBox(height: 8),
                              _ActionRow(text: 'Contact your bank/service provider if documents or numbers were leaked.'),
                              const SizedBox(height: 8),
                              _ActionRow(text: 'Remove the exposed content and report the account or site.'),
                              const SizedBox(height: 8),
                              _ActionRow(text: 'Monitor your accounts for unusual activity.'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              colors: [const Color(0xFF00E5A0).withOpacity(0.16), const Color(0xFF00B8D4).withOpacity(0.08)],
                            ),
                            border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
                          ),
                          child: Column(
                            children: [
                              const Icon(Icons.lock_rounded, color: Color(0xFF00E5A0), size: 32),
                              const SizedBox(height: 10),
                              const Text('Share less. Protect more.', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 8),
                              Text(
                                'Before you share, ask: Who will see this? Do they need it? Could it be misused?',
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
          top: -40,
          left: -40,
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

class _SectionLabel extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  const _SectionLabel({required this.icon, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: color.withOpacity(0.14), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 12),
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _ProtectCard extends StatelessWidget {
  final Color color;
  final String intro;
  final List<String> tips;
  const _ProtectCard({required this.color, required this.intro, required this.tips});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(intro, style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 13, height: 1.6)),
          const SizedBox(height: 14),
          ...tips.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 2),
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(color: color.withOpacity(0.14), shape: BoxShape.circle),
                      child: Icon(Icons.check_rounded, color: color, size: 12),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(t, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13, height: 1.55)),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final String text;
  const _ActionRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 3),
          child: Icon(Icons.arrow_right_rounded, color: Color(0xFFFFB74D), size: 20),
        ),
        const SizedBox(width: 6),
        Expanded(child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 13, height: 1.5))),
      ],
    );
  }
}

