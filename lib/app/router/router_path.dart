enum RouterPath {
  home('home', '/home'),
  settings('settings', '/settings'),
  profile('profile', '/profile'),

  login('login', '/login'),
  dashboard('dashboard', '/dashboard'),

  lesson('classes', '/classes'),
  life('life', '/life'),
  statistics('statistics', '/statistics');

  const RouterPath(
    this.name,
    this.path,
  );
  final String name;
  final String path;
}
