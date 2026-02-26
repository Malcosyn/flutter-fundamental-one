import 'package:flutter/material.dart';

enum NavigationRoute {
  HomeRoute("/"),
  DetailRestRoute("/detail"),
  SearchDetailRestRoute("/detailSearch"),
  SearchRestrRoute("/search"),
  SettingRoute("/setting");

  const NavigationRoute(this.name);
  final String name;
}