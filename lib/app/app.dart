// lib/app/app.dart
import 'package:ds_ver2/app/adaptor/public.dart';
import 'package:ds_ver2/app/common/packages.dart';
import 'package:ds_ver2/app/router/public.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return DSWrapperAdapter(
      wrappers: [
        (child) => DSSnackBarWrapper(child: child),
      ],
      child: const App(),
    );
  }
}

class App extends ConsumerWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData(useMaterial3: true),
      builder: (context, child) {
        // MaterialApp 내부에서 ScaffoldMessenger가 보장됨
        return DSWrapperAdapter(
          wrappers: [
            (_) => DSSnackBarWrapper(child: _),
          ],
          child: child!,
        );
      },
    );
  }
}
