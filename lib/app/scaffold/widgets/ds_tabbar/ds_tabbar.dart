import 'package:ds_ver2/app/common/packages.dart';

class DSTabbar extends ConsumerWidget {
  const DSTabbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: 80,
      width: double.infinity,
      color: Colors.amber,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            tabbarHeader(),
            Spacer(),
            tabbarBody(),
            Spacer(),
            tabbarFooter()
          ],
        ),
      ),
    );
  }
}

Widget tabbarHeader() {
  return Container();
}

Widget tabbarBody() {
  return Container();
}

Widget tabbarFooter() {
  return Container();
}
