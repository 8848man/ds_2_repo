import 'package:ds_ver2/app/common/packages.dart';
import 'package:ds_ver2/app/scaffold/widgets/ds_tabbar/ds_tabbar.dart';
import 'package:ds_ver2/app/scaffold/widgets/ds_drawer/widgets/drawer.dart';

class HomeScaffold extends ConsumerWidget {
  final Widget child;
  const HomeScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: homeContents(child),
    );
  }
}

// Widget homeDrawer() {
//   return DSDrawer();
// }

Widget homeContents(Widget child) {
  return Row(
    children: [
      DSDrawer(),
      Expanded(
        child: Column(
          children: [
            DSTabbar(),
            Expanded(child: child),
          ],
        ),
      ),
    ],
  );
}
