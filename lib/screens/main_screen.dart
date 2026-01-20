import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sipnudge_task/gen/assets.gen.dart';
import 'package:sipnudge_task/utils/widgets/floating_navbar.dart';
import 'package:sipnudge_task/utils/color.dart';

class MainScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({super.key, required this.navigationShell});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: widget.navigationShell,
      bottomNavigationBar: bottomNavigationBar(),
    );
  }

  FloatingNavigationBar bottomNavigationBar() {
    return FloatingNavigationBar(
      // currentIndex: _currentIndex,
      currentIndex: widget.navigationShell.currentIndex,
      selectedIconColor: CustomColor.primaryColor,
      unselectedIconColor: Colors.white,
      onTap: (index) {
        widget.navigationShell.goBranch(
          index,
          initialLocation: index == widget.navigationShell.currentIndex,
        );
      },
      items: [
        FloatingNavigationBarItem(icon: Assets.images.home.path, title: "Home"),
        FloatingNavigationBarItem(
          icon: Assets.images.barChart.path,
          title: "Analysis",
        ),
        FloatingNavigationBarItem(
          icon: Assets.images.emojiEvents.path,
          title: "Goals",
        ),
        FloatingNavigationBarItem(
          icon: Assets.images.settings.path,
          title: "Settings",
        ),
      ],
    );
  }
}
