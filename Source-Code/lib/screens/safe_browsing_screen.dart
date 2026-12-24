import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class SafeBrowsingScreen extends StatefulWidget {
  const SafeBrowsingScreen({super.key});

  @override
  State<SafeBrowsingScreen> createState() => _SafeBrowsingScreenState();
}

class _SafeBrowsingScreenState extends State<SafeBrowsingScreen> {
  int _selectedTab = 0;

  static const _tabs = ['Cookies', 'Browser History', 'Tracking', 'Safe Browsing'];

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
                          'Cookies & Safe Browsing',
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
                        final on = i == _selectedTab;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedTab = i),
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
                        _heroFor(_selectedTab),
                        const SizedBox(height: 20),
                        const SizedBox(height: 14),
                        const CompleteLessonButton(lessonId: 'Safe Browsing'),
                        const SizedBox(height: 20),
                        ..._contentFor(_selectedTab),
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

  Widget _heroFor(int tab) {
    const data = [
      (icon: Icons.cookie_outlined, color: Color(0xFFFFB74D), title: 'Cookies Explained', body: 'Small files websites store on your device to remember you — useful, but also a way to track your activity.'),
      (icon: Icons.history_rounded, color: Color(0xFF64B5F6), title: 'Browser History', body: 'Your browser keeps a log of visited pages, searches, and downloads. Here\'s what it reveals and how to manage it.'),
      (icon: Icons.track_changes_rounded, color: Color(0xFFFF8A65), title: 'Online Tracking', body: 'Companies build profiles from your activity across sites to target ads. Learn how tracking works and how to limit it.'),
      (icon: Icons.shield_rounded, color: Color(0xFF00E5A0), title: 'Safe Browsing Habits', body: 'Practical steps to keep your data, accounts, and device safe every time you go online.'),
    ];
    final d = data[tab];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [d.color.withOpacity(0.16), const Color(0xFF102A40)],
        ),
        border: Border.all(color: d.color.withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: d.color.withOpacity(0.16), borderRadius: BorderRadius.circular(16)),
            child: Icon(d.icon, color: d.color, size: 28),
          ),
          const SizedBox(height: 14),
          Text(d.title, style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(d.body, style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }

  List<Widget> _contentFor(int tab) {
    switch (tab) {
      case 0:
        return const [
          _SectionTitle(icon: Icons.info_outline_rounded, title: 'What are cookies?', color: Color(0xFFFFB74D)),
          SizedBox(height: 10),
          _TextCard(text: 'Cookies are tiny text files a website saves on your browser. They let the site remember things like your login session, shopping cart, language, and preferences so you don\'t have to re-enter them each visit.'),
          SizedBox(height: 12),
          _SectionTitle(icon: Icons.category_outlined, title: 'Types of cookies', color: Color(0xFF64B5F6)),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.verified_user_outlined, color: Color(0xFF00E5A0), title: 'Essential cookies', detail: 'Needed for core features like staying logged in and keeping your cart. Usually can\'t be turned off.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.analytics_outlined, color: Color(0xFF64B5F6), title: 'Analytics cookies', detail: 'Measure how visitors use a site so owners can improve it.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.ads_click_outlined, color: Color(0xFFFF8A65), title: 'Advertising / tracking cookies', detail: 'Follow you across sites to build an interest profile and show targeted ads.'),
          SizedBox(height: 12),
          _SectionTitle(icon: Icons.settings_suggest_outlined, title: 'Manage cookies', color: Color(0xFF00E5A0)),
          SizedBox(height: 10),
          _TextCard(text: 'In browser settings you can block third-party cookies, clear cookies, and choose to accept cookies only from sites you visit. Many sites also show a cookie consent banner giving you control.'),
        ];
      case 1:
        return const [
          _SectionTitle(icon: Icons.search_rounded, title: 'What your history reveals', color: Color(0xFF64B5F6)),
          SizedBox(height: 10),
          _TextCard(text: 'Browser history records pages you visited, search queries, downloads, and often timestamps. On a shared or unattended device, others can see sensitive searches, health or finance pages, and private interests.'),
          SizedBox(height: 12),
          _SectionTitle(icon: Icons.manage_history_rounded, title: 'Take control of your history', color: Color(0xFF00E5A0)),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.visibility_off_rounded, color: Color(0xFF00E5A0), title: 'Use private / incognito mode', detail: 'Stops your browser from saving history and cookies locally after the session. It does not hide activity from your network, employer, or websites.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.delete_sweep_outlined, color: Color(0xFF64B5F6), title: 'Clear history regularly', detail: 'In browser settings, clear browsing data (history, cookies, cache) and choose a time range.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.lock_person_rounded, color: Color(0xFFCE93D8), title: 'Lock your device & browser', detail: 'Use a device PIN and a separate browser profile or password for private access on shared computers.'),
        ];
      case 2:
        return const [
          _SectionTitle(icon: Icons.radar_rounded, title: 'How tracking works', color: Color(0xFFFF8A65)),
          SizedBox(height: 10),
          _TextCard(text: 'Trackers (third-party cookies, pixels, and device fingerprinting) collect bits of your activity across many websites and apps. Combined, they build a detailed profile of your habits, location, and interests — often used for targeted advertising.'),
          SizedBox(height: 12),
          _SectionTitle(icon: Icons.block_rounded, title: 'Limit tracking', color: Color(0xFF00E5A0)),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.do_not_disturb_on_outlined, color: Color(0xFFFF8A65), title: 'Block third-party cookies', detail: 'Stop many cross-site trackers by enabling this in your browser privacy settings.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.extension_outlined, color: Color(0xFF64B5F6), title: 'Use a privacy extension', detail: 'Reputable ad/tracker blockers can reduce tracking scripts and invasive ads.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.shield_outlined, color: Color(0xFF00E5A0), title: 'Choose a privacy-focused browser', detail: 'Browsers with built-in tracking protection block many trackers by default.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.toggle_off_outlined, color: Color(0xFFCE93D8), title: 'Limit ad personalization', detail: 'Turn off personalized ads in your browser, phone, and ad-account settings.'),
        ];
      default:
        return const [
          _SectionTitle(icon: Icons.https_rounded, title: 'Check the connection', color: Color(0xFF00E5A0)),
          SizedBox(height: 10),
          _TextCard(text: 'Look for HTTPS and the padlock icon before entering passwords or payment details. Remember: HTTPS means the connection is encrypted — it does not guarantee the site itself is trustworthy, so still check the exact domain.'),
          SizedBox(height: 12),
          _SectionTitle(icon: Icons.checklist_rounded, title: 'Safe browsing checklist', color: Color(0xFF64B5F6)),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.system_update_rounded, color: Color(0xFF00E5A0), title: 'Keep browser updated', detail: 'Updates patch security flaws and improve built-in phishing/malware protection.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.link_off_rounded, color: Color(0xFFFF8A65), title: 'Avoid suspicious links & downloads', detail: 'Don\'t click urgent pop-ups or install unknown extensions; verify links before opening.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.password_rounded, color: Color(0xFF64B5F6), title: 'Use a password manager', detail: 'It fills passwords only on the real matching domain, helping you avoid fake lookalike sites.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.verified_user_rounded, color: Color(0xFFCE93D8), title: 'Enable safe browsing features', detail: 'Turn on your browser\'s Safe Browsing / enhanced protection to warn about dangerous sites.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.wifi_lock_rounded, color: Color(0xFFFFB74D), title: 'Be careful on public Wi-Fi', detail: 'Use a trusted VPN or mobile data for sensitive activities on unsecured networks.'),
        ];
    }
  }

  Widget _bottomCard() {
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
              Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF7FFFD4), size: 20),
              SizedBox(width: 10),
              Text('Quick habit', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Review your browser privacy settings once a month: clear unnecessary data, remove extensions you don\'t use, and keep tracking protection on.',
            style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13, height: 1.6),
          ),
        ],
      ),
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

class _TextCard extends StatelessWidget {
  final String text;
  const _TextCard({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13.5, height: 1.65)),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _InfoTile({required this.icon, required this.color, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 21)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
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

class _Bg extends StatelessWidget {
  const _Bg();
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)]))),
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFFFFB74D).withOpacity(0.13), Colors.transparent])))),
      ],
    );
  }
}

