import 'package:flutter/foundation.dart';

class ProgressStore extends ChangeNotifier {
  final Set<String> completedLessons = {};
  final Map<String, int> quizScores = {};
  final Set<String> achievements = {};

  static const List<String> allLessons = [
    'Digital Privacy Basics',
    'Personal Info Protection',
    'Password Safety',
    'Two-Factor Guide',
    'Social Media Privacy',
    'Phishing Awareness',
    'Cybercrime Awareness',
    'Encryption Explainer',
    'Safe Browsing',
    'Permissions Guide',
    'Public Wi-Fi Safety',
    'Email & Account Security',
    'Smartphone Protection',
    'Digital Footprint',
    'Daily Privacy Tips',
  ];

  static const List<String> allQuizzes = [
    'Privacy Quiz',
    'Phishing Quiz',
    'Scam Practice',
  ];

  void completeLesson(String id) {
    if (completedLessons.add(id)) {
      _refreshAchievements();
      notifyListeners();
    }
  }

  void recordQuiz(String id, int percent) {
    final p = percent.clamp(0, 100);
    if (quizScores[id] != p) {
      quizScores[id] = p;
      _refreshAchievements();
      notifyListeners();
    }
  }

  void _refreshAchievements() {
    achievements.clear();
    if (completedLessons.isNotEmpty) achievements.add('First Shield');
    if (completedLessons.length >= 3) achievements.add('Quick Learner');
    if (completedLessons.length >= 8) achievements.add('Halfway Hero');
    if (completedLessons.length >= allLessons.length) achievements.add('Privacy Master');
    if (quizScores.isNotEmpty) achievements.add('Quiz Starter');
    if (quizScores.values.any((s) => s >= 80)) achievements.add('Sharp Eye');
    if (quizScores.length >= allQuizzes.length) achievements.add('Scenario Pro');
  }

  double get lessonPercent => allLessons.isEmpty ? 0 : completedLessons.length / allLessons.length * 100;
  double get quizAverage => quizScores.isEmpty ? 0 : quizScores.values.reduce((a, b) => a + b) / quizScores.length;
  double get overallPercent => ((lessonPercent + quizAverage) / 2);
  int get totalActivities => completedLessons.length + quizScores.length;
}

class ProgressScope extends InheritedNotifier<ProgressStore> {
  const ProgressScope({super.key, required ProgressStore store, required super.child})
      : super(notifier: store);

  static ProgressStore of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ProgressScope>()!.notifier!;
}
