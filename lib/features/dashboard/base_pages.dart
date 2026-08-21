import 'package:easy_recap/features/dashboard/models/app_bar_config.dart';
import 'package:easy_recap/features/dashboard/widgets/navbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class BasePages extends StatefulWidget {
  const BasePages({super.key, required this._navigationShell});

  final StatefulNavigationShell _navigationShell;

  @override
  State<StatefulWidget> createState() => _BasePagesState();
}

class _BasePagesState extends State<BasePages> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Map<int, AppBarConfig?>>(
      valueListenable: appBarNotifier,
      builder: (context, configs, _) {
        final int currentIndex = widget._navigationShell.currentIndex;
        final AppBarConfig? config = configs[currentIndex];

        return Scaffold(
          extendBody: true,
          appBar: config == null
              ? null
              : AppBar(
                  automaticallyImplyLeading: false,
                  centerTitle: true,
                  leading: config.leading != null
                      ? AnimatedSwitcher(duration: 250.ms, child: config.leading)
                      : null,
                  title: config.title != null
                      ? AnimatedSwitcher(
                          duration: 250.ms,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0.0, 0.15),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: KeyedSubtree(
                            key: ValueKey(config.title.hashCode),
                            child: config.title ?? const SizedBox.shrink(),
                          ),
                        )
                      : null,
                  actions: [
                    AnimatedSwitcher(
                      duration: 250.ms,
                      child: Row(
                        key: ValueKey(config.actions?.length ?? 0),
                        mainAxisSize: MainAxisSize.min,
                        children: config.actions ?? [],
                      ),
                    ),
                  ],
                  backgroundColor: config.backgroundColor,
                ),
          bottomNavigationBar: NavbarWidget(
            selectedIndex: widget._navigationShell.currentIndex,
            onDestinationSelect: (index) {
              widget._navigationShell.goBranch(
                index,
                initialLocation: index == widget._navigationShell.currentIndex,
              );
            },
            destinations: [
              const DestinationNavbarWidget(
                label: 'Home',
                icon: FaIcon(FontAwesomeIcons.solidHouse),
              ),
              const DestinationNavbarWidget(label: 'Class', icon: FaIcon(FontAwesomeIcons.book)),
              const DestinationNavbarWidget(
                label: 'Activity',
                icon: FaIcon(FontAwesomeIcons.clipboardList),
              ),
              const DestinationNavbarWidget(label: 'Settings', icon: FaIcon(FontAwesomeIcons.gear)),
            ],
          ),
          body: SafeArea(child: widget._navigationShell),
        );
      },
    );
  }
}
