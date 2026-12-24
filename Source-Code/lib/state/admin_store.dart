import 'package:flutter/foundation.dart';

class AdminModule {
  final String id;
  String title;
  String description;
  String category;
  bool enabled;
  AdminModule({required this.id, required this.title, required this.description, required this.category, this.enabled = true});
}

class AdminQuiz {
  final String id;
  String title;
  String topic;
  int questionCount;
  int passPercent;
  bool active;
  AdminQuiz({required this.id, required this.title, required this.topic, required this.questionCount, this.passPercent = 80, this.active = true});
}

class AdminContent {
  final String id;
  String title;
  String body;
  String category;
  bool published;
  AdminContent({required this.id, required this.title, required this.body, required this.category, this.published = true});
}

class AdminNotification {
  final String id;
  String title;
  String body;
  String audience;
  bool enabled;
  AdminNotification({required this.id, required this.title, required this.body, required this.audience, this.enabled = true});
}

class AdminStore extends ChangeNotifier {
  final List<AdminModule> modules = [
    AdminModule(id: 'm1', title: 'Password Safety', description: 'Create strong, unique passwords and use 2FA.', category: 'Accounts'),
    AdminModule(id: 'm2', title: 'Phishing Awareness', description: 'Spot suspicious messages and fake websites.', category: 'Threats'),
    AdminModule(id: 'm3', title: 'Personal Info Protection', description: 'Protect name, phone, address, photos, and documents.', category: 'Privacy'),
    AdminModule(id: 'm4', title: 'Smartphone Protection', description: 'Screen locks, software updates, and app security.', category: 'Devices'),
    AdminModule(id: 'm5', title: 'Digital Footprint', description: 'Understand and manage your online traces.', category: 'Privacy'),
    AdminModule(id: 'm6', title: 'Email & Account Security', description: 'Protect email, spot attachments, secure accounts.', category: 'Accounts'),
    AdminModule(id: 'm7', title: 'Public Wi-Fi Safety', description: 'Browse safely on untrusted networks.', category: 'Browsing'),
    AdminModule(id: 'm8', title: 'Scam Detection Tools', description: 'Interactive fraud checklist and practice scenarios.', category: 'Threats'),
  ];

  final List<AdminQuiz> quizzes = [
    AdminQuiz(id: 'q1', title: 'Privacy Quiz', topic: 'General Privacy', questionCount: 10, passPercent: 80),
    AdminQuiz(id: 'q2', title: 'Phishing Quiz', topic: 'Phishing & Scams', questionCount: 4, passPercent: 75),
    AdminQuiz(id: 'q3', title: 'Scam Practice', topic: 'Fraud Detection', questionCount: 4, passPercent: 75),
  ];

  final List<AdminContent> contents = [
    AdminContent(id: 'c1', title: 'Daily Privacy Tip', body: 'Review app permissions once a month and remove access you no longer need.', category: 'Daily Tips'),
    AdminContent(id: 'c2', title: 'Lock Screen Checklist', body: 'Use a 6+ digit PIN, short auto-lock, and hide sensitive notifications.', category: 'Checklists'),
    AdminContent(id: 'c3', title: 'Pause Before You Click', body: 'Verify urgent messages through an official app or number before responding.', category: 'Awareness'),
    AdminContent(id: 'c4', title: 'Update Reminder', body: 'Turn on automatic OS and app updates so security patches install promptly.', category: 'Awareness'),
  ];

  final List<AdminNotification> notifications = [
    AdminNotification(id: 'n1', title: 'New privacy modules available', body: 'Explore the latest guides on email security, smartphone protection, and digital footprint.', audience: 'All users'),
    AdminNotification(id: 'n2', title: 'Weekly quiz reminder', body: 'Test your scam-spotting skills with the updated Privacy Quiz.', audience: 'Learners', enabled: false),
  ];

  String _nextId(String prefix) => '$prefix${DateTime.now().microsecondsSinceEpoch}';

  void addModule({required String title, required String description, required String category}) {
    modules.add(AdminModule(id: _nextId('m'), title: title, description: description, category: category));
    notifyListeners();
  }

  void updateModule(AdminModule item, {required String title, required String description, required String category}) {
    item.title = title;
    item.description = description;
    item.category = category;
    notifyListeners();
  }

  void toggleModule(AdminModule item) { item.enabled = !item.enabled; notifyListeners(); }
  void deleteModule(AdminModule item) { modules.remove(item); notifyListeners(); }

  void addQuiz({required String title, required String topic, required int questionCount, required int passPercent}) {
    quizzes.add(AdminQuiz(id: _nextId('q'), title: title, topic: topic, questionCount: questionCount, passPercent: passPercent));
    notifyListeners();
  }

  void updateQuiz(AdminQuiz item, {required String title, required String topic, required int questionCount, required int passPercent}) {
    item.title = title;
    item.topic = topic;
    item.questionCount = questionCount;
    item.passPercent = passPercent;
    notifyListeners();
  }

  void toggleQuiz(AdminQuiz item) { item.active = !item.active; notifyListeners(); }
  void deleteQuiz(AdminQuiz item) { quizzes.remove(item); notifyListeners(); }

  void addContent({required String title, required String body, required String category}) {
    contents.add(AdminContent(id: _nextId('c'), title: title, body: body, category: category));
    notifyListeners();
  }

  void updateContent(AdminContent item, {required String title, required String body, required String category}) {
    item.title = title;
    item.body = body;
    item.category = category;
    notifyListeners();
  }

  void toggleContent(AdminContent item) { item.published = !item.published; notifyListeners(); }
  void deleteContent(AdminContent item) { contents.remove(item); notifyListeners(); }

  void addNotification({required String title, required String body, required String audience}) {
    notifications.insert(0, AdminNotification(id: _nextId('n'), title: title, body: body, audience: audience));
    notifyListeners();
  }

  void updateNotification(AdminNotification item, {required String title, required String body, required String audience}) {
    item.title = title;
    item.body = body;
    item.audience = audience;
    notifyListeners();
  }

  void toggleNotification(AdminNotification item) { item.enabled = !item.enabled; notifyListeners(); }
  void deleteNotification(AdminNotification item) { notifications.remove(item); notifyListeners(); }

  List<AdminNotification> get activeNotifications => notifications.where((n) => n.enabled).toList();
  int get enabledModules => modules.where((m) => m.enabled).length;
  int get activeQuizzes => quizzes.where((q) => q.active).length;
  int get publishedContents => contents.where((c) => c.published).length;
}

class AdminScope extends InheritedNotifier<AdminStore> {
  const AdminScope({super.key, required AdminStore store, required super.child}) : super(notifier: store);

  static AdminStore of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AdminScope>()!.notifier!;
}
