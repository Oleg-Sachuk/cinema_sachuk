import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мої квитки')),
      body: ListenableBuilder(
        listenable: ticketsState,
        builder: (context, _) {
          final list = ticketsState.tickets;
          if (list.isEmpty) {
            return const Center(child: Text('Квитків поки немає'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final t = list[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.confirmation_number, size: 36),
                  title: Text(t.movieTitle),
                  subtitle: Text(
                    '${t.date}, ${t.time}, зал ${t.hall}\n'
                    'Місця: ${t.seats.join(', ')}',
                  ),
                  trailing: Text('${t.total} грн'),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
