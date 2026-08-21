import 'package:easy_recap/features/dashboard/models/app_bar_config.dart';
import 'package:flutter/material.dart';

class ScreenHeader extends StatefulWidget {
  final int branchIndex;
  final Widget? title;
  final List<Widget>? actions;
  final Widget? leading;
  final Color? backgroundColor;
  final Widget child;

  const ScreenHeader({
    super.key,
    required this.branchIndex,
    this.title,
    this.actions,
    this.leading,
    this.backgroundColor,
    required this.child,
  });

  @override
  State<StatefulWidget> createState() => _ScreenHeaderState();
}

class _ScreenHeaderState extends State<ScreenHeader> {
  void applyHeader() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final map = Map<int, AppBarConfig?>.from(appBarNotifier.value);
      map[widget.branchIndex] = AppBarConfig(
        title: widget.title,
        actions: widget.actions,
        leading: widget.leading,
        backgroundColor: widget.backgroundColor,
      );
      appBarNotifier.value = map;
    });
  }

  @override
  void initState() {
    super.initState();
    applyHeader();
  }

  @override
  void didUpdateWidget(covariant ScreenHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    applyHeader();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
