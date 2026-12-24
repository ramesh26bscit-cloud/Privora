import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class DailyTipsScreen extends StatefulWidget {
  const DailyTipsScreen({super.key});

  @override
  State<DailyTipsScreen> createState() => _DailyTipsScreenState();
}

class _DailyTipsScreenState extends State<DailyTipsScreen> {
  int _tipOfDayIndex = 0;
  String _category = 'All';
  final Set<int> _saved = {};

  static const _categories = ['All', 'Privacy', 'Passwords', 'Devices', 'Browsing', 'Scams'];

  static const _tips = <_Tip>[
    _Tip(
      icon: Icons.two_wheeler_rounded,
      category: 'Passwords',
      color: Color(0xFF00E5A0),
      title: 'Turn on two-factor authentication',
      body: 'Add a second verification step to your email, bank, and social accounts. Even if a password leaks, 2FA keeps attackers out.',
    ),
    _Tip(
      icon: Icons.lock_outline_rounded,
      category: 'Passwords',
      color: Color(0xFF64B5F6),
      title: 'Never reuse a password',
      body: 'Use a different, strong password for every account. A password manager can create and remember them for you.',
    ),
    _Tip(
      icon: Icons.system_update_rounded,
      category: 'Devices',
      color: Color(0xFF00B8D4),
      title: 'Install updates promptly',
      body: 'Software updates fix security flaws. Turn on automatic updates for your phone, computer, browser, and apps.',
    ),
    _Tip(
      icon: Icons.wifi_lock_rounded,
      category: 'Browsing',
      color: Color(0xFFFFB74D),
      title: 'Be careful on public Wi-Fi',
      body: 'Avoid banking or logging into sensitive accounts on open networks. Use a trusted VPN or your mobile data instead.',
    ),
    _Tip(
      icon: Icons.phishing_rounded,
      category: 'Scams',
      color: Color(0xFFFF8A65),
      title: 'Pause before you click',
      body: 'Urgent messages demanding fast action are a common scam. Verify the sender and type real website addresses yourself.',
    ),
    _Tip(
      icon: Icons.location_off_rounded,
      category: 'Privacy',
      color: Color(0xFFCE93D8),
      title: 'Hide your location in posts',
      body: 'Turn off location tags on photos and avoid sharing your real-time whereabouts or travel plans publicly.',
    ),
    _Tip(
      icon: Icons.admin_panel_settings_rounded,
      category: 'Privacy',
      color: Color(0xFF7FFFD4),
      title: 'Review app permissions',
      body: 'Check which apps can access your camera, microphone, contacts, and location. Remove anything that isn\'t necessary.',
    ),
    _Tip(
      icon: Icons.shield_rounded,
      category: 'Devices',
      color: Color(0xFF00E5A0),
      title: 'Lock your devices',
      body: 'Use a strong PIN, pattern, fingerprint, or face ID and enable auto-lock so your data is protected if a device is lost.',
    ),
    _Tip(
      icon: Icons.backup_rounded,
      category: 'Devices',
      color: Color(0xFF64B5F6),
      title: 'Back up important data',
      body: 'Keep regular backups of your photos and files in a secure cloud or external drive to protect against loss or ransomware.',
    ),
    _Tip(
      icon: Icons.visibility_off_rounded,
      category: 'Privacy',
      color: Color(0xFFCE93D8),
      title: 'Think before you share',
      body: 'Photos, full names, addresses, and documents can be saved and copied forever. Share the minimum needed.',
    ),
    _Tip(
      icon: Icons.link_off_rounded,
      category: 'Scams',
      color: Color(0xFFFF8A65),
      title: 'Never share one-time codes',
      body: 'No legitimate company will ask for your OTP, PIN, or password by call or message. Keep them to yourself.',
    ),
    _Tip(
      icon: Icons.https_rounded,
      category: 'Browsing',
      color: Color(0xFF00B8D4),
      title: 'Check for HTTPS',
      body: 'Look for the padlock and "https" before entering personal or payment info, and double-check the exact domain spelling.',
    ),
    _Tip(
      icon: Icons.apps_rounded,
      category: 'Devices',
      color: Color(0xFFFFB74D),
      title: 'Install apps from official stores',
      body: 'Avoid unknown APKs or third-party downloads that may contain malware. Check reviews and developer details first.',
    ),
    _Tip(
      icon: Icons.person_off_rounded,
      category: 'Privacy',
      color: Color(0xFF7FFFD4),
      title: 'Audit your privacy settings',
      body: 'Review social media and account privacy settings regularly — default options and app updates can change them.',
    ),
    _Tip(
      icon: Icons.vpn_key_rounded,
      category: 'Passwords',
      color: Color(0xFF64B5F6),
      title: 'Try a memorable passphrase',
      body: 'A long phrase of unrelated words with a number and symbol is both easy to remember and hard to crack.',
    ),
    _Tip(
      icon: Icons.notifications_active_rounded,
      category: 'Scams',
      color: Color(0xFFFF8A65),
      title: 'Enable login alerts',
      body: 'Turn on sign-in notifications for your important accounts so you notice suspicious access right away.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tipOfDayIndex = DateTime.now().day % _tips.length;
  }

  List<_Tip> get _filtered => _category == 'All'
      ? _tips
      : _tips.where((t) => t.category == _category).toList();

  void _nextTip() => setState(() => _tipOfDayIndex = (_tipOfDayIndex + 1) % _tips.length);
  void _prevTip() => setState(() => _tipOfDayIndex = (_tipOfDayIndex - 1) % _tips.length);

  @override
  Widget build(BuildContext context) {
    final featured = _tips[_tipOfDayIndex];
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
                          'Daily Safety Tips',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5A0).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.local_fire_department_rounded, color: Color(0xFF7FFFD4), size: 14),
                            const SizedBox(width: 5),
                            Text('${_saved.length} saved', style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 11, fontWeight: FontWeight.w700)),
                          ],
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
                        Row(
                          children: [
                            const Icon(Icons.today_rounded, color: Color(0xFF7FFFD4), size: 16),
                            const SizedBox(width: 8),
                            Text(
                              'TODAY\'S TIP  •  ${_dateLabel()}',
                              style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.6),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _featuredCard(featured),
                        const SizedBox(height: 24),
                        const SizedBox(height: 14),
                        const CompleteLessonButton(lessonId: 'Daily Privacy Tips'),
                        const SizedBox(height: 24),
                        const _SectionTitle(icon: Icons.tips_and_updates_rounded, title: 'All Tips', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 8),
                        Text('Pick a category to browse quick privacy & security habits.', style: TextStyle(color: Colors.white.withOpacity(0.65), fontSize: 13, height: 1.5)),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 38,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _categories.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                            itemBuilder: (context, i) {
                              final cat = _categories[i];
                              final selected = cat == _category;
                              return GestureDetector(
                                onTap: () => setState(() => _category = cat),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: selected ? const Color(0xFF00E5A0).withOpacity(0.18) : Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: selected ? const Color(0xFF00E5A0).withOpacity(0.6) : Colors.white.withOpacity(0.08)),
                                  ),
                                  child: Text(
                                    cat,
                                    style: TextStyle(
                                      color: selected ? const Color(0xFF7FFFD4) : Colors.white60,
                                      fontSize: 12.5,
                                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 14),
                        ..._filtered.map((t) {
                          final idx = _tips.indexOf(t);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _TipCard(
                              tip: t,
                              saved: _saved.contains(idx),
                              onSave: () => setState(() => _saved.contains(idx) ? _saved.remove(idx) : _saved.add(idx)),
                            ),
                          );
                        }),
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

  String _dateLabel() {
    final now = DateTime.now();
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[now.month - 1]} ${now.day}';
  }

  Widget _featuredCard(_Tip tip) {
    final saved = _saved.contains(_tipOfDayIndex);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F3A3A), Color(0xFF102A40)],
        ),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.28)),
        boxShadow: [BoxShadow(color: const Color(0xFF00E5A0).withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(color: tip.color.withOpacity(0.16), borderRadius: BorderRadius.circular(15)),
                child: Icon(tip.icon, color: tip.color, size: 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tip.category.toUpperCase(), style: TextStyle(color: tip.color, fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 1)),
                    const SizedBox(height: 4),
                    Text('Tip ${_tipOfDayIndex + 1} of ${_tips.length}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => setState(() => saved ? _saved.remove(_tipOfDayIndex) : _saved.add(_tipOfDayIndex)),
                icon: Icon(saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: saved ? const Color(0xFF00E5A0) : Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(tip.title, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800, height: 1.25)),
          const SizedBox(height: 10),
          Text(tip.body, style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.65)),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton.icon(
                onPressed: _prevTip,
                icon: const Icon(Icons.chevron_left_rounded, size: 18),
                label: const Text('Previous'),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white70, side: BorderSide(color: Colors.white.withOpacity(0.15)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
              ),
              Text('${_tipOfDayIndex + 1}/${_tips.length}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
              OutlinedButton.icon(
                onPressed: _nextTip,
                icon: const Icon(Icons.chevron_right_rounded, size: 18),
                label: const Text('Next'),
                style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF7FFFD4), side: BorderSide(color: const Color(0xFF00E5A0).withOpacity(0.35)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  final _Tip tip;
  final bool saved;
  final VoidCallback onSave;
  const _TipCard({required this.tip, required this.saved, required this.onSave});

  @override
  Widget build(BuildContext context) {
    final c = tip.color;
    return Container(
      padding: const EdgeInsets.all(14),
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
            decoration: BoxDecoration(color: c.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(tip.icon, color: c, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(tip.title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700))),
                    InkWell(onTap: onSave, child: Icon(saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: saved ? const Color(0xFF00E5A0) : Colors.white38, size: 20)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(tip.body, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 12.5, height: 1.5)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                  child: Text(tip.category, style: TextStyle(color: c, fontSize: 10, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Tip {
  final IconData icon;
  final String category;
  final Color color;
  final String title;
  final String body;
  const _Tip({required this.icon, required this.category, required this.color, required this.title, required this.body});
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
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.14), Colors.transparent])))),
      ],
    );
  }
}

