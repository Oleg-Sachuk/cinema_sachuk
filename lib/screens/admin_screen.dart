import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/movies_data.dart';
import '../state/app_state.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tickets = ticketsState.tickets;
    var income = 0;
    for (final t in tickets) {
      income += t.total;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Адмін-панель'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/profile'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.local_movies),
              title: Text('Фільмів в афіші: ${movies.length}'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.confirmation_number),
              title: Text('Продано квитків: ${tickets.length}'),
              subtitle: Text('Виручка: $income грн'),
            ),
          ),
        ],
      ),
    );
  }
}
