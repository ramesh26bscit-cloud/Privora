import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class SocialMediaPrivacyScreen extends StatefulWidget {
  const SocialMediaPrivacyScreen({super.key});

  @override
  State<SocialMediaPrivacyScreen> createState() => _SocialMediaPrivacyScreenState();
}

class _SocialMediaPrivacyScreenState extends State<SocialMediaPrivacyScreen> {
  int _selected = 0;
  final Map<int, Set<int>> _done = {};

  static const _guides = <_PlatformGuide>[
    _PlatformGuide(
      name: 'Instagram',
      icon: Icons.camera_alt_rounded,
      color: Color(0xFFE1306C),
      subtitle: 'Control who sees your photos and stories',
      tips: [
        _Tip('Make your account private', 'Go to Settings > Privacy > Account privacy and turn on Private account so only approved followers see your posts.'),
        _Tip('Manage story & reel visibility', 'Use Close Friends, hide stories from specific people, and control who can reply or share.'),
        _Tip('Review followers & tags', 'Remove unknown followers. Turn on "Manually approve tags" so tagged photos need your approval.'),
        _Tip('Limit messages & mentions', 'In Privacy settings, control who can message, mention, or tag you to reduce spam and harassment.'),
        _Tip('Protect location & activity', 'Avoid location tags on posts, turn off activity status, and think before sharing real-time whereabouts.'),
      ],
    ),
    _PlatformGuide(
      name: 'WhatsApp',
      icon: Icons.chat_rounded,
      color: Color(0xFF25D366),
      subtitle: 'Keep your chats and profile private',
      tips: [
        _Tip('Control profile visibility', 'Set Last seen, Profile photo, About, and Status to "My contacts" or "Nobody" under Privacy settings.'),
        _Tip('Enable two-step verification', 'Add a PIN in Settings > Account > Two-step verification to protect your account from takeover.'),
        _Tip('Manage groups & contacts', 'Set "Who can add me to groups" to My contacts. Block and report unknown or spam numbers.'),
        _Tip('Secure your chats', 'Use disappearing messages when appropriate and never share verification codes with anyone.'),
        _Tip('Check backups & devices', 'Use encrypted backups if enabled. Review linked devices regularly and log out unknown sessions.'),
      ],
    ),
    _PlatformGuide(
      name: 'Facebook',
      icon: Icons.facebook_rounded,
      color: Color(0xFF1877F2),
      subtitle: 'Limit what others can see about you',
      tips: [
        _Tip('Review post audience', 'Set default audience to Friends. Use "Limit past posts" to change old public posts to Friends.'),
        _Tip('Hide personal details', 'Check your profile for phone number, email, birthday, and address. Set each to Only me or Friends.'),
        _Tip('Control tags and timeline', 'Enable tag review and profile review so posts you\'re tagged in need approval before appearing.'),
        _Tip('Manage apps & permissions', 'Remove old apps/websites connected to Facebook that you no longer use.'),
        _Tip('Turn on security alerts', 'Enable login alerts and two-factor authentication to catch suspicious access early.'),
      ],
    ),
    _PlatformGuide(
      name: 'TikTok',
      icon: Icons.music_note_rounded,
      color: Color(0xFFFF6A88),
      subtitle: 'Stay safe while sharing short videos',
      tips: [
        _Tip('Set account to private', 'In Privacy settings, enable Private account so you approve who follows you.'),
        _Tip('Limit interactions', 'Control who can comment, duet, stitch, or send direct messages (Friends or No one).'),
        _Tip('Protect personal info', 'Avoid showing your school, home, or live location in videos. Turn off contact syncing if not needed.'),
        _Tip('Manage downloads & visibility', 'Disable video downloads and control whether your account is suggested to others.'),
        _Tip('Use Family/Screen time controls', 'Review screen time and restricted mode settings for a safer experience.'),
      ],
    ),
    _PlatformGuide(
      name: 'X (Twitter)',
      icon: Icons.alternate_email_rounded,
      color: Color(0xFFB0BEC5),
      subtitle: 'Protect your posts and conversations',
      tips: [
        _Tip('Protect your posts', 'Enable "Protect your posts" so only approved followers can see them if you want a private audience.'),
        _Tip('Control messages & tags', 'Limit who can DM you and control photo tagging to reduce unwanted contact.'),
        _Tip('Turn off location sharing', 'Avoid adding precise location to posts and review location permissions on your device.'),
        _Tip('Review connected apps', 'Remove third-party apps you don\'t trust or no longer use from account settings.'),
        _Tip('Filter harmful content', 'Use muted words, blocked accounts, and notification filters to reduce scams and abuse.'),
      ],
    ),
    _PlatformGuide(
      name: 'Snapchat',
      icon: Icons.location_off_rounded,
      color: Color(0xFFFFD54F),
      subtitle: 'Control who can contact and locate you',
      tips: [
        _Tip('Use Ghost Mode', 'Turn on Ghost Mode in Snap Map so your location is not visible to others.'),
        _Tip('Control who can contact you', 'Set "Who can contact me" and "Who can view my story" to Friends only.'),
        _Tip('Be careful with snaps', 'Remember screenshots can happen. Don\'t share sensitive photos or personal documents.'),
        _Tip('Review friends & requests', 'Accept requests only from people you know and remove unknown contacts.'),
        _Tip('Enable two-factor authentication', 'Turn on 2FA in settings to protect your account from unauthorized access.'),
      ],
    ),
  ];

  Set<int> _doneFor(int platform) => _done.putIfAbsent(platform, () => <int>{});

  @override
  Widget build(BuildContext context) {
    final guide = _guides[_selected];
    final done = _doneFor(_selected);
    final progress = done.length / guide.tips.length;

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
                          'Social Media Privacy',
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
                        const SizedBox(height: 20),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Social Media Privacy'),
                        const Text('Choose a platform', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 44,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _guides.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 10),
                            itemBuilder: (context, i) {
                              final g = _guides[i];
                              final selected = i == _selected;
                              return GestureDetector(
                                onTap: () => setState(() => _selected = i),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: selected ? g.color.withOpacity(0.18) : Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: selected ? g.color.withOpacity(0.7) : Colors.white.withOpacity(0.08)),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(g.icon, size: 18, color: selected ? g.color : Colors.white60),
                                      const SizedBox(width: 8),
                                      Text(
                                        g.name,
                                        style: TextStyle(
                                          color: selected ? Colors.white : Colors.white70,
                                          fontSize: 13,
                                          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        _platformHeader(guide, progress, done.length),
                        const SizedBox(height: 14),
                        ...List.generate(guide.tips.length, (i) {
                          final tip = guide.tips[i];
                          final isDone = done.contains(i);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _TipCard(
                              tip: tip,
                              color: guide.color,
                              done: isDone,
                              onTap: () {
                                setState(() {
                                  if (isDone) {
                                    done.remove(i);
                                  } else {
                                    done.add(i);
                                  }
                                });
                              },
                            ),
                          );
                        }),
                        const SizedBox(height: 14),
                        _generalTips(),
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
          colors: [Color(0xFF2A1B3D), Color(0xFF102A40)],
        ),
        border: Border.all(color: const Color(0xFFCE93D8).withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFCE93D8).withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.groups_rounded, color: Color(0xFFCE93D8), size: 28),
          ),
          const SizedBox(height: 14),
          const Text(
            'Social Media\nPrivacy Guides',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2),
          ),
          const SizedBox(height: 10),
          Text(
            'Practical privacy settings and habits for the apps you use every day. Pick a platform and follow the checklist.',
            style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _platformHeader(_PlatformGuide guide, double progress, int doneCount) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: guide.color.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: guide.color.withOpacity(0.14), borderRadius: BorderRadius.circular(12)),
                child: Icon(guide.icon, color: guide.color, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(guide.name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(guide.subtitle, style: TextStyle(color: Colors.white.withOpacity(0.62), fontSize: 12)),
                  ],
                ),
              ),
              Text('$doneCount/${guide.tips.length}', style: TextStyle(color: guide.color, fontSize: 13, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: Colors.white.withOpacity(0.08),
              valueColor: AlwaysStoppedAnimation<Color>(guide.color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _generalTips() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.tips_and_updates_rounded, color: Color(0xFF7FFFD4), size: 20),
              SizedBox(width: 10),
              Text('Works on any platform', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          _bullet('Use a strong, unique password and enable 2FA on every account.'),
          _bullet('Think before posting: personal details can be copied and shared forever.'),
          _bullet('Review privacy settings after app updates — defaults can change.'),
          _bullet('Accept friend/follow requests only from people you know.'),
          _bullet('Report and block suspicious accounts, scams, or harassment.'),
        ],
      ),
    );
  }

  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.circle, size: 6, color: Color(0xFF00E5A0)),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 13, height: 1.5))),
        ],
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  final _Tip tip;
  final Color color;
  final bool done;
  final VoidCallback onTap;
  const _TipCard({required this.tip, required this.color, required this.done, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: done ? color.withOpacity(0.08) : const Color(0xFF0F2230),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: done ? color.withOpacity(0.35) : Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 24,
              height: 24,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: done ? color.withOpacity(0.2) : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: done ? color : Colors.white24, width: 1.5),
              ),
              child: done ? Icon(Icons.check_rounded, size: 15, color: color) : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tip.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      decoration: done ? TextDecoration.lineThrough : TextDecoration.none,
                      decorationColor: Colors.white38,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(tip.description, style: TextStyle(color: Colors.white.withOpacity(0.66), fontSize: 13, height: 1.55)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlatformGuide {
  final String name;
  final IconData icon;
  final Color color;
  final String subtitle;
  final List<_Tip> tips;
  const _PlatformGuide({required this.name, required this.icon, required this.color, required this.subtitle, required this.tips});
}

class _Tip {
  final String title;
  final String description;
  const _Tip(this.title, this.description);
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
          right: -40,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(colors: [const Color(0xFFCE93D8).withOpacity(0.14), Colors.transparent]),
            ),
          ),
        ),
      ],
    );
  }
}



