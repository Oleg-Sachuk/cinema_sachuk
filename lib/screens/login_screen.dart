import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';

class LoginScreen extends StatelessWidget {
  final String? from;

  const LoginScreen({super.key, this.from});

  void _close(BuildContext context) {
    if (from == '/profile') {
      context.go('/profile');
    } else {
      StatefulNavigationShell.of(context).goBranch(0);
    }
  }

  void _login(BuildContext context, String name, {bool isAdmin = false}) {
    auth.login(name, isAdmin: isAdmin);
    final target = from;
    if (target != null) {
      context.go(target);
    } else {
      StatefulNavigationShell.of(context).goBranch(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вхід'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => _close(context),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Щоб купувати квитки, потрібно увійти',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => _login(context, 'Олег Сачук'),
                child: const Text('Увійти як глядач'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () =>
                    _login(context, 'Адміністратор', isAdmin: true),
                child: const Text('Увійти як адміністратор'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
