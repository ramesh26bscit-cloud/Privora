import 'package:flutter/material.dart';
import '../state/progress_store.dart';

class CompleteLessonButton extends StatelessWidget {
  final String lessonId;
  const CompleteLessonButton({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    final store = ProgressScope.of(context);
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final isDone = store.completedLessons.contains(lessonId);
        const color = Color(0xFF00E5A0);
        return SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: isDone ? null : () => store.completeLesson(lessonId),
            icon: Icon(isDone ? Icons.check_circle_rounded : Icons.task_alt_rounded, size: 18),
            label: Text(isDone ? 'Lesson completed' : 'Mark lesson as complete'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 13),
              foregroundColor: isDone ? color : const Color(0xFF7FFFD4),
              disabledForegroundColor: color,
              backgroundColor: isDone ? color.withOpacity(0.1) : color.withOpacity(0.05),
              side: BorderSide(color: color.withOpacity(isDone ? 0.4 : 0.35)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              textStyle: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
            ),
          ),
        );
      },
    );
  }
}
