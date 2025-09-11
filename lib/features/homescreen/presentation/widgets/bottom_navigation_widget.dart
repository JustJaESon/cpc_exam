import 'package:flutter/material.dart';

class BottomNavigationWidget extends StatelessWidget {
  const BottomNavigationWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      selectedLabelStyle: Theme.of(context)
          .textTheme
          .labelSmall!
          .copyWith(color: Theme.of(context).colorScheme.primary),
      unselectedLabelStyle: Theme.of(context)
          .textTheme
          .labelSmall!
          .copyWith(color: Theme.of(context).colorScheme.primary),
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.play_arrow),
          label: 'Videos',
        ),
        BottomNavigationBarItem(
            icon: Icon(
              Icons.add_box,
              color: Theme.of(context).colorScheme.primary,
              size: 42,
            ),
            label: ""),
        BottomNavigationBarItem(
          icon: Icon(Icons.message),
          label: 'Settings',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
