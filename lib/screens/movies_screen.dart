import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/movies_data.dart';
import '../state/app_state.dart';

const weekdayNames = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Нд'];

class MoviesScreen extends StatelessWidget {
  final String? date;

  const MoviesScreen({super.key, this.date});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selected = DateTime.tryParse(date ?? '') ?? today;
    final selectedText = formatDate(selected);
    final list = movies.where((m) => m.showsOn(selected)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Афіша')),
      body: Column(
        children: [
          SizedBox(
            height: 64,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              children: [
                for (var i = 0; i < 7; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _dateChip(context, today.add(Duration(days: i)),
                        selectedText),
                  ),
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('На цю дату сеансів немає'))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final movie = list[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.local_movies, size: 36),
                          title: Text(movie.title),
                          subtitle: Text(
                            '${movie.genre}, ${movie.duration} хв, ${movie.age}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context
                              .go('/movies/${movie.id}?date=$selectedText'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _dateChip(BuildContext context, DateTime day, String selectedText) {
    final text = formatDate(day);
    return ChoiceChip(
      label: Text('${weekdayNames[day.weekday - 1]} ${day.day}'),
      selected: text == selectedText,
      onSelected: (_) => context.go('/movies?date=$text'),
    );
  }
}
