import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../models/course.dart';

class CourseDetailPage extends StatelessWidget {
  final String id;

  const CourseDetailPage({super.key, required this.id});

  Course? _findCourse() {
    for (final course in sampleCourses) {
      if (course.id == id) return course;
    }
    return null;
  }

  Future<void> _confirmEnroll(BuildContext context, Course course) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Enroll in ${course.code}?'),
        content: Text('Do you want to enroll in ${course.title} (${course.units} units)?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Enroll'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Enrolled in ${course.code}.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = _findCourse();

    if (course == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Course Details')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
              const SizedBox(height: 12),
              const Text('Course not found'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.canPop() ? context.pop() : context.go('/'),
                child: const Text('Back to Courses'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(course.code)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              course.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Instructor: ${course.instructor}'),
            Text('Credits: ${course.units} units'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => _confirmEnroll(context, course),
                child: const Text('Enroll'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}