import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  final Uri uri;

  const HomeShell({
    super.key,
    required this.navigationShell,
    required this.uri,
  });

  void _back(BuildContext context) {
    final fromProfile = uri.path == '/login' &&
        uri.queryParameters['from'] == '/profile';
    if (uri.path == '/admin' || fromProfile) {
      context.go('/profile');
    } else {
      navigationShell.goBranch(0);
    }
  }

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex || index == 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: uri.path == '/movies',
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _back(context);
        }
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _onTap,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.movie_outlined),
              selectedIcon: Icon(Icons.movie),
              label: 'Афіша',
            ),
            NavigationDestination(
              icon: Icon(Icons.confirmation_number_outlined),
              selectedIcon: Icon(Icons.confirmation_number),
              label: 'Мої квитки',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Профіль',
            ),
          ],
        ),
      ),
    );
  }
}
