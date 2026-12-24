import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class PermissionsGuideScreen extends StatefulWidget {
  const PermissionsGuideScreen({super.key});

  @override
  State<PermissionsGuideScreen> createState() => _PermissionsGuideScreenState();
}

class _PermissionsGuideScreenState extends State<PermissionsGuideScreen> {
  int _selected = 0;
  final Map<int, Set<int>> _done = {};

  static const _permissions = <_PermGuide>[
    _PermGuide(
      name: 'Camera',
      icon: Icons.camera_alt_rounded,
      color: Color(0xFF64B5F6),
      intro: 'Gives an app access to take photos and record video. Misuse can expose your surroundings, face, or private documents.',
      steps: [
        'Android: Settings > Apps > [App] > Permissions > Camera',
        'iPhone: Settings > Privacy & Security > Camera',
        'Set to "Allow only while using the app" or "Ask every time".',
        'Turn off for apps that don\'t need a camera to function.',
        'Review camera access before video calls or QR scanners.',
      ],
      tip: 'Check the camera indicator light/icon whenever the camera is active.',
    ),
    _PermGuide(
      name: 'Microphone',
      icon: Icons.mic_rounded,
      color: Color(0xFFCE93D8),
      intro: 'Lets an app record audio. Unnecessary access could capture private conversations.',
      steps: [
        'Android: Settings > Apps > [App] > Permissions > Microphone',
        'iPhone: Settings > Privacy & Security > Microphone',
        'Allow only while using the app (e.g., calls, voice notes).',
        'Disable for apps with no voice feature.',
        'Watch for the mic indicator when you are not speaking into the device.',
      ],
      tip: 'Use the OS mic toggle (or quick settings) to mute all apps instantly when needed.',
    ),
    _PermGuide(
      name: 'Location',
      icon: Icons.location_on_rounded,
      color: Color(0xFFFF8A65),
      intro: 'Shows your whereabouts. Precise location can reveal your home, workplace, and daily routine.',
      steps: [
        'Android: Settings > Location > App permissions',
        'iPhone: Settings > Privacy & Security > Location Services',
        'Choose "While using the app" and prefer "Approximate location" when precision isn\'t needed.',
        'Select "Never" for apps unrelated to maps or delivery.',
        'Disable "Precise Location" for apps that only need general area.',
      ],
      tip: 'Turn off location sharing in social media posts and use "Approximate" whenever possible.',
    ),
    _PermGuide(
      name: 'Contacts',
      icon: Icons.contacts_rounded,
      color: Color(0xFF00E5A0),
      intro: 'Allows an app to read your address book, including names, phone numbers, and emails of people you know.',
      steps: [
        'Android: Settings > Apps > [App] > Permissions > Contacts',
        'iPhone: Settings > Privacy & Security > Contacts',
        'Allow only for messaging or calling apps you truly use.',
        'Deny for games, flashlight, or unrelated apps that request it.',
        'Revoke access after one-time contact sync if possible.',
      ],
      tip: 'Protecting contacts also protects the privacy of friends and family in your phone.',
    ),
    _PermGuide(
      name: 'Storage / Files',
      icon: Icons.folder_open_rounded,
      color: Color(0xFFFFB74D),
      intro: 'Grants access to your photos, documents, downloads, and files. Broad access can expose personal documents.',
      steps: [
        'Android: Settings > Apps > [App] > Permissions > Photos & video / Files',
        'iPhone: Settings > Privacy & Security > Photos (choose "Selected Photos")',
        'Prefer "Selected photos" or "Ask every time" instead of full access.',
        'Limit file access to apps you trust for documents.',
        'Remove access for apps you no longer use.',
      ],
      tip: 'Share individual files/photos instead of granting access to your entire library.',
    ),
  ];

  Set<int> _doneFor(int i) => _done.putIfAbsent(i, () => <int>{});

  @override
  Widget build(BuildContext context) {
    final g = _permissions[_selected];
    final done = _doneFor(_selected);
    final progress = done.length / g.steps.length;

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
                          'Manage App Permissions',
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
                        const CompleteLessonButton(lessonId: 'Permissions Guide'),
                        const _SectionTitle(icon: Icons.info_outline_rounded, title: 'Why permissions matter', color: Color(0xFF00E5A0)),
                        const SizedBox(height: 10),
                        const _TextCard(
                          text: 'App permissions control what your camera, microphone, location, contacts, and files an app can use. Grant only what an app needs to do its job, and review permissions regularly — you can change them anytime in your device settings.',
                        ),
                        const SizedBox(height: 22),
                        const Text('Choose a permission', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 44,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _permissions.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 10),
                            itemBuilder: (context, i) {
                              final p = _permissions[i];
                              final on = i == _selected;
                              return GestureDetector(
                                onTap: () => setState(() => _selected = i),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: on ? p.color.withOpacity(0.18) : Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: on ? p.color.withOpacity(0.7) : Colors.white.withOpacity(0.08)),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(p.icon, size: 18, color: on ? p.color : Colors.white60),
                                      const SizedBox(width: 8),
                                      Text(p.name, style: TextStyle(color: on ? Colors.white : Colors.white70, fontSize: 13, fontWeight: on ? FontWeight.w700 : FontWeight.w500)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 18),
                        _permHeader(g, progress, done.length),
                        const SizedBox(height: 12),
                        const _SectionTitle(icon: Icons.tune_rounded, title: 'How to manage it', color: Color(0xFF64B5F6)),
                        const SizedBox(height: 10),
                        ...List.generate(g.steps.length, (i) {
                          final isDone = done.contains(i);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _StepTile(
                              step: g.steps[i],
                              color: g.color,
                              done: isDone,
                              onTap: () => setState(() => isDone ? done.remove(i) : done.add(i)),
                            ),
                          );
                        }),
                        const SizedBox(height: 12),
                        _tipCard(g.tip, g.color),
                        const SizedBox(height: 22),
                        const _SectionTitle(icon: Icons.checklist_rounded, title: 'Golden rules', color: Color(0xFF7FFFD4)),
                        const SizedBox(height: 10),
                        _rulesCard(),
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
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.26)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.admin_panel_settings_rounded, color: Color(0xFF00E5A0), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('You Control Access', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Apps ask for access to your camera, mic, location, contacts, and files. Here\'s how to allow only what you need — and take it back anytime.',
            style: TextStyle(color: Colors.white.withOpacity(0.74), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _permHeader(_PermGuide g, double progress, int doneCount) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: g.color.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: g.color.withOpacity(0.14), borderRadius: BorderRadius.circular(12)),
                child: Icon(g.icon, color: g.color, size: 23),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text('${g.name} permission', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700))),
              Text('$doneCount/${g.steps.length}', style: TextStyle(color: g.color, fontSize: 12, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          Text(g.intro, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13, height: 1.55)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.white.withOpacity(0.08),
              valueColor: AlwaysStoppedAnimation<Color>(g.color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tipCard(String tip, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.22)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.tips_and_updates_outlined, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(tip, style: TextStyle(color: Colors.white.withOpacity(0.84), fontSize: 13, height: 1.55))),
        ],
      ),
    );
  }

  Widget _rulesCard() {
    const rules = [
      'Only grant permissions an app genuinely needs for its purpose.',
      'Choose "While using the app" or "Ask every time" over "Always allow".',
      'Prefer approximate location and selected photos over full access.',
      'Audit permissions monthly and remove access for unused apps.',
      'Uninstall apps that demand unrelated sensitive permissions.',
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Column(
        children: rules
            .map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 2),
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.14), shape: BoxShape.circle),
                        child: const Icon(Icons.check_rounded, color: Color(0xFF00E5A0), size: 12),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(r, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13, height: 1.5))),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  final String step;
  final Color color;
  final bool done;
  final VoidCallback onTap;
  const _StepTile({required this.step, required this.color, required this.done, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: done ? color.withOpacity(0.08) : const Color(0xFF0F2230),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: done ? color.withOpacity(0.35) : Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 22,
              height: 22,
              margin: const EdgeInsets.only(top: 1),
              decoration: BoxDecoration(
                color: done ? color.withOpacity(0.2) : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: done ? color : Colors.white24, width: 1.5),
              ),
              child: done ? Icon(Icons.check_rounded, size: 14, color: color) : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                step,
                style: TextStyle(
                  color: done ? Colors.white.withOpacity(0.9) : Colors.white.withOpacity(0.78),
                  fontSize: 13,
                  height: 1.5,
                  decoration: done ? TextDecoration.lineThrough : TextDecoration.none,
                  decorationColor: Colors.white38,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PermGuide {
  final String name;
  final IconData icon;
  final Color color;
  final String intro;
  final List<String> steps;
  final String tip;
  const _PermGuide({required this.name, required this.icon, required this.color, required this.intro, required this.steps, required this.tip});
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
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF64B5F6).withOpacity(0.14), Colors.transparent])))),
      ],
    );
  }
}


