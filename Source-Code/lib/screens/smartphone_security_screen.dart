import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class SmartphoneSecurityScreen extends StatefulWidget {
  const SmartphoneSecurityScreen({super.key});

  @override
  State<SmartphoneSecurityScreen> createState() => _SmartphoneSecurityScreenState();
}

class _SmartphoneSecurityScreenState extends State<SmartphoneSecurityScreen> {
  int _selected = 0;
  final Map<int, Set<int>> _done = {};

  static const _tabs = ['Screen Locks', 'Software Updates', 'App Security'];

  static const _sections = <List<_Item>>[
    [
      _Item(icon: Icons.lock_rounded, color: Color(0xFF00E5A0), title: 'Use a strong screen lock', detail: 'Set a PIN (6+ digits), alphanumeric password, pattern, or biometric (fingerprint/face). Avoid easy codes like 1234 or your birthday.'),
      _Item(icon: Icons.fingerprint_rounded, color: Color(0xFF64B5F6), title: 'Enable biometrics wisely', detail: 'Fingerprint or face unlock is convenient and hard to guess. Remember that a strong PIN is still needed after restarts.'),
      _Item(icon: Icons.timer_outlined, color: Color(0xFFFFB74D), title: 'Set auto-lock to a short time', detail: 'Make the screen lock automatically after 30 seconds to 1 minute of inactivity so a momentary lapse doesn\'t expose your phone.'),
      _Item(icon: Icons.notifications_off_outlined, color: Color(0xFFCE93D8), title: 'Hide sensitive notifications', detail: 'Turn off message previews and code notifications on the lock screen so private info isn\'t visible without unlocking.'),
      _Item(icon: Icons.gps_fixed_rounded, color: Color(0xFFFF8A65), title: 'Enable "Find My Device"', detail: 'Turn on remote locate, lock, and erase so you can protect your data if your phone is lost or stolen.'),
    ],
    [
      _Item(icon: Icons.system_update_rounded, color: Color(0xFF00E5A0), title: 'Install OS updates promptly', detail: 'Android and iOS updates patch security vulnerabilities. Enable automatic updates so you don\'t miss critical fixes.'),
      _Item(icon: Icons.apps_outage_rounded, color: Color(0xFF64B5F6), title: 'Update apps automatically', detail: 'Outdated apps can contain known flaws. Turn on auto-updates in the Play Store / App Store.'),
      _Item(icon: Icons.security_rounded, color: Color(0xFFFFB74D), title: 'Install security patches', detail: 'Don\'t postpone "security patch" or "emergency update" notices — they often fix actively exploited bugs.'),
      _Item(icon: Icons.restart_alt_rounded, color: Color(0xFF00B8D4), title: 'Restart your phone regularly', detail: 'Rebooting applies pending updates and can clear certain temporary threats or background issues.'),
      _Item(icon: Icons.backup_rounded, color: Color(0xFFCE93D8), title: 'Back up before major updates', detail: 'Keep your photos and data backed up in case an update goes wrong or your device needs a reset.'),
    ],
    [
      _Item(icon: Icons.storefront_outlined, color: Color(0xFF00E5A0), title: 'Install apps from official stores', detail: 'Use Google Play or the Apple App Store. Avoid unknown APKs or sideloaded apps that may contain malware.'),
      _Item(icon: Icons.admin_panel_settings_rounded, color: Color(0xFF64B5F6), title: 'Review permissions before granting', detail: 'Only allow what an app needs (camera, mic, location, contacts, storage). Choose "While using" or "Ask every time".'),
      _Item(icon: Icons.star_rate_rounded, color: Color(0xFFFFB74D), title: 'Check reviews & developer', detail: 'Look at download counts, ratings, and developer reputation before installing — especially for banking or privacy apps.'),
      _Item(icon: Icons.delete_forever_outlined, color: Color(0xFFFF8A65), title: 'Remove unused apps', detail: 'Uninstall apps you no longer use. Fewer apps means fewer permissions and a smaller attack surface.'),
      _Item(icon: Icons.play_arrow_rounded, color: Color(0xFFCE93D8), title: 'Use Google Play Protect / app verification', detail: 'Keep built-in app scanning enabled to detect and block harmful apps automatically.'),
      _Item(icon: Icons.verified_user_outlined, color: Color(0xFF00B8D4), title: 'Protect app accounts', detail: 'Use unique passwords and 2FA for important apps, and avoid staying permanently logged in on shared devices.'),
    ],
  ];

  Set<int> _doneFor(int tab) => _done.putIfAbsent(tab, () => <int>{});

  @override
  Widget build(BuildContext context) {
    final items = _sections[_selected];
    final done = _doneFor(_selected);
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
                          'Smartphone Protection',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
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
                          onTap: () => setState(() => _selected = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: on ? const Color(0xFF00E5A0).withOpacity(0.18) : Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: on ? const Color(0xFF00E5A0).withOpacity(0.6) : Colors.white.withOpacity(0.08)),
                            ),
                            child: Text(
                              _tabs[i],
                              style: TextStyle(
                                color: on ? const Color(0xFF7FFFD4) : Colors.white60,
                                fontSize: 13,
                                fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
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
                        const SizedBox(height: 20),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Smartphone Protection'),
                        _progressCard(items.length, done.length),
                        const SizedBox(height: 16),
                        ...List.generate(items.length, (i) {
                          final isDone = done.contains(i);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _TipTile(
                              item: items[i],
                              done: isDone,
                              onTap: () => setState(() => isDone ? done.remove(i) : done.add(i)),
                            ),
                          );
                        }),
                        const SizedBox(height: 14),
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
            child: const Icon(Icons.smartphone_rounded, color: Color(0xFF00E5A0), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Secure Your Smartphone', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Your phone holds your messages, photos, accounts, and identity. Protect it with a strong screen lock, timely software updates, and careful app habits.',
            style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _progressCard(int total, int doneCount) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Protection checklist', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Tap each step you have done', style: TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Text('$doneCount/$total', style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(width: 12),
          SizedBox(
            width: 70,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: total == 0 ? 0 : doneCount / total,
                minHeight: 7,
                backgroundColor: Colors.white.withOpacity(0.08),
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00E5A0)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomCard() {
    const points = [
      'A locked phone + updated software + trusted apps = strong everyday protection.',
      'If your phone is lost or stolen, use "Find My Device" to lock or erase it remotely.',
      'Review screen lock, update settings, and app permissions whenever you get a new phone.',
    ];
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
          const Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF7FFFD4), size: 20),
              SizedBox(width: 10),
              Text('Remember', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          ...points.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(padding: EdgeInsets.only(top: 7), child: Icon(Icons.circle, size: 6, color: Color(0xFF00E5A0))),
                    const SizedBox(width: 10),
                    Expanded(child: Text(p, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.55))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _TipTile extends StatelessWidget {
  final _Item item;
  final bool done;
  final VoidCallback onTap;
  const _TipTile({required this.item, required this.done, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = item.color;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: done ? c.withOpacity(0.08) : const Color(0xFF0F2230),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: done ? c.withOpacity(0.35) : Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: c.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
              child: Icon(item.icon, color: c, size: 21),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            decoration: done ? TextDecoration.lineThrough : TextDecoration.none,
                            decorationColor: Colors.white38,
                          ),
                        ),
                      ),
                      Icon(done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: done ? c : Colors.white24, size: 20),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(item.detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Item {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _Item({required this.icon, required this.color, required this.title, required this.detail});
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



