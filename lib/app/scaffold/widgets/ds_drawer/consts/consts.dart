import 'package:ds_ver2/app/router/router_path.dart';
import 'package:ds_ver2/app/scaffold/widgets/ds_drawer/models/sidebar_model.dart';

const List<SidebarModel> upperSidebarItems = [
  SidebarModel('수업', RouterPath.lesson, ''),
  SidebarModel('생활', RouterPath.life, ''),
  SidebarModel('통계', RouterPath.statistics, ''),
];

const List<SidebarModel> lowerSidebarItems = [
  SidebarModel('수', RouterPath.lesson, ''),
  SidebarModel('생', RouterPath.life, ''),
  SidebarModel('통', RouterPath.statistics, ''),
];
