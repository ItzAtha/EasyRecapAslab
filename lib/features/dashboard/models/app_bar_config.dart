import 'package:flutter/material.dart';

class AppBarConfig {
  final Widget? title;
  final List<Widget>? actions;
  final Widget? leading;
  final Color? backgroundColor;

  const AppBarConfig({this.title, this.actions, this.leading, this.backgroundColor});
}

final ValueNotifier<Map<int, AppBarConfig?>> appBarNotifier =
    ValueNotifier<Map<int, AppBarConfig?>>({});
