import 'package:ds_ver2/app/common/packages.dart';
import 'package:ds_ver2/app/router/app_router.dart';
import 'package:ds_ver2/app/scaffold/widgets/ds_drawer/consts/consts.dart';
import 'package:ds_ver2/app/scaffold/widgets/ds_drawer/models/sidebar_model.dart';

class DSDrawer extends ConsumerWidget {
  const DSDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: double.infinity,
      width: 80,
      color: Colors.blue,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            ...List.generate(
              upperSidebarItems.length,
              (index) {
                return DSIndicator(sidebarModel: upperSidebarItems[index]);
              },
            ),
            Spacer(),
            ...List.generate(
              lowerSidebarItems.length,
              (index) {
                return DSIndicator(sidebarModel: lowerSidebarItems[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class DSIndicator extends ConsumerWidget {
  final SidebarModel sidebarModel;
  const DSIndicator({super.key, required this.sidebarModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: GestureDetector(
        onTap: () {
          final router = ref.read(appRouterProvider);
          router.goNamed(sidebarModel.routerPath.name);
        },
        child: Container(
          width: 24,
          height: 24,
          color: Colors.orange,
          child: Text(sidebarModel.menu),
        ),
      ),
    );
  }
}
