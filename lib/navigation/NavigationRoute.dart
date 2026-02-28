enum NavigationRoute {
  HomeRoute("/"),
  DetailRestRoute("/detail"),
  SearchDetailRestRoute("/detailSearch"),
  SearchRestrRoute("/search"),
  FavoriteRoute("/favorite"),
  SettingRoute("/setting");

  const NavigationRoute(this.name);
  final String name;
}
