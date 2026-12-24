import 'package:flutter/material.dart';
import '../state/admin_store.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selected = 0;
  static const _tabs = ['Overview', 'Modules', 'Quizzes', 'Content', 'Notifications'];

  @override
  Widget build(BuildContext context) {
    final store = AdminScope.of(context);
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFF07131F),
          floatingActionButton: _selected == 0 ? null : FloatingActionButton.extended(
            onPressed: () => _openAdd(context, store, _selected),
            backgroundColor: const Color(0xFF00E5A0),
            foregroundColor: const Color(0xFF062A1E),
            icon: const Icon(Icons.add_rounded),
            label: Text(_addLabel(_selected)),
          ),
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
                          const Expanded(child: Text('Administrator Dashboard', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
                          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.12), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.3))), child: const Text('ADMIN', style: TextStyle(color: Color(0xFF7FFFD4), fontSize: 11, fontWeight: FontWeight.w800))),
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
                                child: Text(_tabs[i], style: TextStyle(color: on ? const Color(0xFF7FFFD4) : Colors.white60, fontSize: 13, fontWeight: on ? FontWeight.w700 : FontWeight.w500)),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 96),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _hero(store),
                            const SizedBox(height: 18),
                            if (_selected == 0) ..._overview(store),
                            if (_selected == 1) ..._modules(store),
                            if (_selected == 2) ..._quizzes(store),
                            if (_selected == 3) ..._content(store),
                            if (_selected == 4) ..._notifications(store),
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
      },
    );
  }

  String _addLabel(int tab) => ['', 'Add module', 'Add quiz', 'Add content', 'New notification'][tab];

  Widget _hero(AdminStore store) {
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
          Container(width: 52, height: 52, decoration: BoxDecoration(color: const Color(0xFF00E5A0).withOpacity(0.15), borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.admin_panel_settings_rounded, color: Color(0xFF00E5A0), size: 28)),
          const SizedBox(height: 14),
          const Text('Manage Learning Experience', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text('Control educational modules, quizzes, learning content, and in-app notifications. Changes apply immediately in this session and are kept in memory only.', style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 13.5, height: 1.6)),
        ],
      ),
    );
  }

  List<Widget> _overview(AdminStore store) {
    final stats = <_Stat>[
      _Stat('Modules', '${store.enabledModules}/${store.modules.length}', Icons.menu_book_rounded, const Color(0xFF00E5A0), 1),
      _Stat('Quizzes', '${store.activeQuizzes}/${store.quizzes.length}', Icons.quiz_rounded, const Color(0xFF64B5F6), 2),
      _Stat('Content', '${store.publishedContents}/${store.contents.length}', Icons.article_outlined, const Color(0xFFFFB74D), 3),
      _Stat('Notifications', '${store.activeNotifications.length}/${store.notifications.length}', Icons.notifications_active_rounded, const Color(0xFFCE93D8), 4),
    ];
    return [
      const Text('Overview', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.35,
        children: stats.map((s) => GestureDetector(
          onTap: () => setState(() => _selected = s.tab),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: s.color.withOpacity(0.25))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(s.icon, color: s.color, size: 24),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.value, style: TextStyle(color: s.color, fontSize: 22, fontWeight: FontWeight.w800)),
                  Text(s.label, style: const TextStyle(color: Colors.white60, fontSize: 12.5)),
                ]),
              ],
            ),
          ),
        )).toList(),
      ),
      const SizedBox(height: 20),
      const _TextCard(text: 'Use the tabs above or the + button to create and edit items. Toggle switches publish or hide modules, quizzes, content, and notifications right away. All administrative data is in-memory for this demo and is not stored on any server.'),
      const SizedBox(height: 14),
      _quickActions(store),
    ];
  }

  Widget _quickActions(AdminStore store) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick actions', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          _ActionButton(icon: Icons.check_circle_outline_rounded, label: 'Publish all modules', color: const Color(0xFF00E5A0), onTap: () {
            for (final m in store.modules) { m.enabled = true; }
            store.notifyListeners();
            _toast('All modules published');
          }),
          _ActionButton(icon: Icons.campaign_outlined, label: 'Send a test notification', color: const Color(0xFFCE93D8), onTap: () => _openAdd(context, store, 4)),
          _ActionButton(icon: Icons.notifications_off_outlined, label: 'Mute all notifications', color: const Color(0xFFFF8A65), onTap: () {
            for (final n in store.notifications) { n.enabled = false; }
            store.notifyListeners();
            _toast('All notifications muted');
          }),
        ],
      ),
    );
  }

  List<Widget> _modules(AdminStore store) {
    return [
      Text('Educational modules (${store.modules.length})', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      ...store.modules.map((m) => _AdminItemCard(
        icon: Icons.menu_book_rounded,
        color: const Color(0xFF00E5A0),
        title: m.title,
        subtitle: '${m.category} • ${m.description}',
        tag: m.enabled ? 'Published' : 'Draft',
        enabled: m.enabled,
        onToggle: () => store.toggleModule(m),
        onEdit: () => _editItem(context, title: 'Edit module', fields: [
          _Field('Title', m.title), _Field('Description', m.description), _Field('Category', m.category),
        ], onSave: (v) => store.updateModule(m, title: v[0], description: v[1], category: v[2])),
        onDelete: () { store.deleteModule(m); _toast('Module removed'); },
      )),
    ];
  }

  List<Widget> _quizzes(AdminStore store) {
    return [
      Text('Quizzes (${store.quizzes.length})', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      ...store.quizzes.map((q) => _AdminItemCard(
        icon: Icons.quiz_rounded,
        color: const Color(0xFF64B5F6),
        title: q.title,
        subtitle: '${q.topic} • ${q.questionCount} questions • Pass ${q.passPercent}%',
        tag: q.active ? 'Active' : 'Disabled',
        enabled: q.active,
        onToggle: () => store.toggleQuiz(q),
        onEdit: () => _editItem(context, title: 'Edit quiz', fields: [
          _Field('Title', q.title), _Field('Topic', q.topic), _Field('Questions', '$q.questionCount', numeric: true), _Field('Pass %', '$q.passPercent', numeric: true),
        ], onSave: (v) => store.updateQuiz(q, title: v[0], topic: v[1], questionCount: int.tryParse(v[2]) ?? q.questionCount, passPercent: int.tryParse(v[3]) ?? q.passPercent)),
        onDelete: () { store.deleteQuiz(q); _toast('Quiz removed'); },
      )),
    ];
  }

  List<Widget> _content(AdminStore store) {
    return [
      Text('Learning content (${store.contents.length})', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      ...store.contents.map((c) => _AdminItemCard(
        icon: Icons.article_outlined,
        color: const Color(0xFFFFB74D),
        title: c.title,
        subtitle: '${c.category} • ${c.body}',
        tag: c.published ? 'Published' : 'Draft',
        enabled: c.published,
        onToggle: () => store.toggleContent(c),
        onEdit: () => _editItem(context, title: 'Edit learning content', fields: [
          _Field('Title', c.title), _Field('Body', c.body), _Field('Category', c.category),
        ], onSave: (v) => store.updateContent(c, title: v[0], body: v[1], category: v[2])),
        onDelete: () { store.deleteContent(c); _toast('Content removed'); },
      )),
    ];
  }

  List<Widget> _notifications(AdminStore store) {
    return [
      Text('App notifications (${store.notifications.length})', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      if (store.notifications.isEmpty) const _TextCard(text: 'No notifications yet. Use the + button to create one.'),
      ...store.notifications.map((n) => _AdminItemCard(
        icon: Icons.notifications_none_rounded,
        color: const Color(0xFFCE93D8),
        title: n.title,
        subtitle: '${n.audience} • ${n.body}',
        tag: n.enabled ? 'Live in app' : 'Muted',
        enabled: n.enabled,
        onToggle: () => store.toggleNotification(n),
        onEdit: () => _editItem(context, title: 'Edit notification', fields: [
          _Field('Title', n.title), _Field('Message', n.body), _Field('Audience', n.audience),
        ], onSave: (v) => store.updateNotification(n, title: v[0], body: v[1], audience: v[2])),
        onDelete: () { store.deleteNotification(n); _toast('Notification removed'); },
      )),
    ];
  }

  void _toast(String msg) {
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: const Color(0xFF0F3A3A)));
  }

  Future<void> _openAdd(BuildContext context, AdminStore store, int tab) async {
    if (tab == 1) {
      await _editItem(context, title: 'Add educational module', fields: [const _Field('Title', ''), const _Field('Description', ''), const _Field('Category', 'Privacy')], onSave: (v) {
        store.addModule(title: v[0], description: v[1], category: v[2]);
        _toast('Module added');
      });
    } else if (tab == 2) {
      await _editItem(context, title: 'Add quiz', fields: [const _Field('Title', ''), const _Field('Topic', 'General Privacy'), const _Field('Questions', '5', numeric: true), const _Field('Pass %', '80', numeric: true)], onSave: (v) {
        store.addQuiz(title: v[0], topic: v[1], questionCount: int.tryParse(v[2]) ?? 5, passPercent: int.tryParse(v[3]) ?? 80);
        _toast('Quiz added');
      });
    } else if (tab == 3) {
      await _editItem(context, title: 'Add learning content', fields: [const _Field('Title', ''), const _Field('Body', ''), const _Field('Category', 'Awareness')], onSave: (v) {
        store.addContent(title: v[0], body: v[1], category: v[2]);
        _toast('Content added');
      });
    } else if (tab == 4) {
      await _editItem(context, title: 'Create app notification', fields: [const _Field('Title', ''), const _Field('Message', ''), const _Field('Audience', 'All users')], onSave: (v) {
        store.addNotification(title: v[0], body: v[1], audience: v[2]);
        _toast('Notification sent to app inbox');
      });
    }
  }

  Future<void> _editItem(BuildContext context, {required String title, required List<_Field> fields, required void Function(List<String>) onSave}) {
    final controllers = fields.map((f) => TextEditingController(text: f.value)).toList();
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF0F2230),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(fields.length, (i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TextField(
                controller: controllers[i],
                keyboardType: fields[i].numeric ? TextInputType.number : TextInputType.text,
                maxLines: fields[i].numeric ? 1 : null,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  labelText: fields[i].label,
                  labelStyle: const TextStyle(color: Colors.white54),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.white.withOpacity(0.12))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF00E5A0))),
                ),
              ),
            )),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (controllers.any((c) => c.text.trim().isEmpty)) return;
              onSave(controllers.map((c) => c.text.trim()).toList());
              Navigator.of(dialogContext).pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00E5A0), foregroundColor: const Color(0xFF062A1E)),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

class _Stat {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final int tab;
  const _Stat(this.label, this.value, this.icon, this.color, this.tab);
}

class _Field {
  final String label;
  final String value;
  final bool numeric;
  const _Field(this.label, this.value, {this.numeric = false});
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.label, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Row(children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 13.5))),
          const Icon(Icons.chevron_right_rounded, color: Colors.white30),
        ]),
      ),
    );
  }
}

class _AdminItemCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String tag;
  final bool enabled;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _AdminItemCard({required this.icon, required this.color, required this.title, required this.subtitle, required this.tag, required this.enabled, required this.onToggle, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: enabled ? color.withOpacity(0.28) : Colors.white.withOpacity(0.06))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 40, height: 40, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 20)),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700))),
              Switch(value: enabled, onChanged: (_) => onToggle, activeColor: color),
            ],
          ),
          const SizedBox(height: 8),
          Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 12.5, height: 1.5)),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4), decoration: BoxDecoration(color: enabled ? color.withOpacity(0.14) : Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(8)), child: Text(tag, style: TextStyle(color: enabled ? color : Colors.white38, fontSize: 11, fontWeight: FontWeight.w700))),
              const Spacer(),
              IconButton(onPressed: onEdit, icon: const Icon(Icons.edit_outlined, color: Color(0xFF7FFFD4), size: 19), tooltip: 'Edit', constraints: const BoxConstraints(), padding: const EdgeInsets.all(6)),
              IconButton(onPressed: onDelete, icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFFF8A80), size: 19), tooltip: 'Delete', constraints: const BoxConstraints(), padding: const EdgeInsets.all(6)),
            ],
          ),
        ],
      ),
    );
  }
}

class _TextCard extends StatelessWidget {
  final String text;
  const _TextCard({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))), child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13.5, height: 1.6)));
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
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.13), Colors.transparent])))),
      ],
    );
  }
}
