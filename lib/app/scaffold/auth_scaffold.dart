import 'package:ds_ver2/app/common/packages.dart';

class AuthScaffold extends ConsumerWidget {
  final Widget child;
  const AuthScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('Auth'),
      // ),
      drawer: authDrawer(),
      body: authContents(child),
    );
  }
}

Widget authDrawer() {
  return Drawer();
}

Widget authContents(Widget child) {
  return Container(width: 500, child: child);
}
