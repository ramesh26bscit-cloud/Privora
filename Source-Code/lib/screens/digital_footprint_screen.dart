import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class DigitalFootprintScreen extends StatefulWidget {
  const DigitalFootprintScreen({super.key});

  @override
  State<DigitalFootprintScreen> createState() => _DigitalFootprintScreenState();
}

class _DigitalFootprintScreenState extends State<DigitalFootprintScreen> {
  int _selected = 0;
  final Map<int, Set<int>> _done = {};

  static const _tabs = ['What Creates It', 'Why It Matters', 'Manage Yours'];

  static const _sections = <List<_Item>>[
    [
      _Item(icon: Icons.post_add_rounded, color: Color(0xFFE1306C), title: 'Social media posts & photos', detail: 'Posts, stories, comments, tags, check-ins, and photos leave a lasting trail — including location and faces of others.'),
      _Item(icon: Icons.search_rounded, color: Color(0xFF64B5F6), title: 'Searches & browsing history', detail: 'Search engines and browsers record queries and visited sites, building a picture of your interests and habits.'),
      _Item(icon: Icons.shopping_bag_outlined, color: Color(0xFFFFB74D), title: 'Online purchases & reviews', detail: 'Orders, delivery addresses, payment records, and product reviews link your identity to buying behavior.'),
      _Item(icon: Icons.cookie_outlined, color: Color(0xFFCE93D8), title: 'Cookies, tracking & app activity', detail: 'Trackers and apps log clicks, location, device info, and usage across sites to profile you over time.'),
      _Item(icon: Icons.email_outlined, color: Color(0xFF00E5A0), title: 'Emails, messages & sign-ups', detail: 'Accounts, newsletters, and app registrations store your name, email, phone, and preferences on many servers.'),
      _Item(icon: Icons.location_on_outlined, color: Color(0xFFFF8A65), title: 'Location & check-ins', detail: 'GPS tags, map searches, ride-sharing, and location permissions build a timeline of where you go.'),
    ],
    [
      _Item(icon: Icons.visibility_rounded, color: Color(0xFFFF8A65), title: 'It is hard to erase', detail: 'Screenshots, reposts, cached pages, and archived data can survive even after you delete the original.'),
      _Item(icon: Icons.person_search_rounded, color: Color(0xFFCE93D8), title: 'Personal safety risks', detail: 'Addresses, routines, and photos can be misused for stalking, harassment, or physical burglary.'),
      _Item(icon: Icons.ads_click_outlined, color: Color(0xFF64B5F6), title: 'Profiling & targeted ads', detail: 'Data brokers combine your activity to infer habits, beliefs, and finances for advertising or resale.'),
      _Item(icon: Icons.gpp_maybe_outlined, color: Color(0xFFFFB74D), title: 'Scams & social engineering', detail: 'Details you share publicly help scammers craft convincing, personalized phishing messages.'),
      _Item(icon: Icons.work_outline_rounded, color: Color(0xFF00E5A0), title: 'Reputation & opportunities', detail: 'Employers, schools, and others may review public footprints; old posts can affect future chances.'),
    ],
    [
      _Item(icon: Icons.search_off_rounded, color: Color(0xFF00E5A0), title: 'Audit your footprint', detail: 'Google yourself and check social media, data broker sites, and old accounts to see what is public.'),
      _Item(icon: Icons.delete_sweep_outlined, color: Color(0xFF64B5F6), title: 'Delete old posts & accounts', detail: 'Remove outdated posts, close accounts you no longer use, and clear search and browsing history.'),
      _Item(icon: Icons.privacy_tip_outlined, color: Color(0xFFFFB74D), title: 'Tighten privacy settings', detail: 'Set profiles private, limit who can see/tag you, and disable location tags and activity status.'),
      _Item(icon: Icons.shield_outlined, color: Color(0xFFCE93D8), title: 'Limit tracking & sharing', detail: 'Block third-party cookies, use tracking protection, and avoid oversharing personal details.'),
      _Item(icon: Icons.manage_accounts_rounded, color: Color(0xFFFF8A65), title: 'Manage data & opt out', detail: 'Use platform "Download your data" and privacy dashboards; request deletion and opt out of data brokers where possible.'),
      _Item(icon: Icons.edit_note_rounded, color: Color(0xFF00B8D4), title: 'Think before you post', detail: 'Ask: Would I be comfortable with this seen publicly, years from now, or by a stranger? Share less by default.'),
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
                          'Your Digital Footprint',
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
                        const SizedBox(height: 12),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Digital Footprint'),
                        const _TextCard(
                          text: 'A digital footprint is the trail of data you leave behind whenever you use the internet — both what you actively share and what is collected passively in the background.',
                        ),
                        const SizedBox(height: 16),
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
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF2A1B3D), Color(0xFF102A40)]),
        border: Border.all(color: const Color(0xFFCE93D8).withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFFCE93D8).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.track_changes_rounded, color: Color(0xFFCE93D8), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Everything Leaves a Trace', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Understand how everyday online activity builds your digital footprint — and take back control of what you leave behind.',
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
                Text('Action checklist', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Tap items as you review them', style: TextStyle(color: Colors.white54, fontSize: 12)),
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
              Text('Two kinds of footprint', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Active: what you intentionally post, comment, and share. Passive: data collected quietly (IP address, location, cookies, activity logs). You can manage both by sharing less, adjusting privacy settings, and cleaning up regularly.',
            style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.6),
          ),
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
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFFCE93D8).withOpacity(0.14), Colors.transparent])))),
      ],
    );
  }
}


