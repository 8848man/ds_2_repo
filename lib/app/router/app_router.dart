import 'package:ds_ver2/features/sign_up/presentation/screen/sign_up.dart';

import './_index.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final user = ref.read(currentUserProvider);

      final goingPublic = _publicPaths.contains(state.matchedLocation);
      // 로그인 안 된 상태인데, 공개 경로가 아니라면 → 로그인으로
      if (user == null && !goingPublic) {
        return RouterPath.login.path;
      }

      // 로그인 상태인데 로그인/회원가입 화면에 있다면 → 대시보드로
      if (user != null && goingPublic) {
        return RouterPath.dashboard.path;
      }

      return null;
    },
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          print('test002');
          return AuthScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: RouterPath.login.path,
            name: RouterPath.login.name,
            builder: (_, __) => const LoginScreen(),
          ),
          GoRoute(
            path: RouterPath.signUp.path,
            name: RouterPath.signUp.name,
            builder: (_, __) => const SignUpScreen(),
          ),
        ],
      ),
      ShellRoute(
        builder: (context, state, child) {
          return HomeScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: RouterPath.dashboard.path,
            name: RouterPath.dashboard.name,
            builder: (_, __) => const DashboardScreen(),
          ),
          GoRoute(
            path: RouterPath.lesson.path,
            name: RouterPath.lesson.name,
            builder: (_, __) => const LessonScreen(),
          ),
          GoRoute(
            path: RouterPath.life.path,
            name: RouterPath.life.name,
            builder: (_, __) => const LifeScreen(),
          ),
          GoRoute(
            path: RouterPath.statistics.path,
            name: RouterPath.statistics.name,
            builder: (_, __) => const StatisticsScreen(),
          ),
        ],
      ),
    ],
  );
});
// 로그인 없이 접근 가능한 경로들 (화이트리스트)
const _publicPaths = [
  '/login',
  '/signUp',
  '/forgot-password',
];
