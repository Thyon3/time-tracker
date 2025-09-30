import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:time_tracker/src/constants/keys.dart';

class TabNavigation extends StatelessWidget {
  const TabNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      key: const Key(Keys.tabBar),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.work),
          label: 'Jobs',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.list),
          label: 'Entries',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Account',
        ),
      ],
      onTap: (index) {
        switch (index) {
          case 0:
            context.go('/jobs');
            break;
          case 1:
            context.go('/entries');
            break;
          case 2:
            context.go('/account');
            break;
        }
      },
    );
  }
}
