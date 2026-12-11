import 'package:go_router/go_router.dart';
import 'screens/sign_up_page.dart';
import 'screens/home_tabs.dart';
import 'screens/course_detail_page.dart';

final router = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (_, _) => const SignUpPage(),
    ),
    GoRoute(
      path: '/',
      builder: (_, _) => const HomeTabs(),
      routes: [
        GoRoute(
          path: 'courses/:id',
          builder: (context, state) => CourseDetailPage(
            id: state.pathParameters['id']!,
          ),
        ),
      ],
    ),
  ],
);