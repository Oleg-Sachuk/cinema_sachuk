import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/movies_data.dart';
import '../state/app_state.dart';

class MovieScreen extends StatelessWidget {
  final String movieId;
  final String? date;

  const MovieScreen({super.key, required this.movieId, this.date});

  @override
  Widget build(BuildContext context) {
    final movie = findMovie(movieId);
    if (movie == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Фільм')),
        body: Center(child: Text('Фільм $movieId не знайдено')),
      );
    }

    final day = date ?? formatDate(DateTime.now());
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(movie.title, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('${movie.genre}, ${movie.duration} хв, ${movie.age}'),
          const SizedBox(height: 12),
          Text(movie.description, style: textTheme.bodyLarge),
          const SizedBox(height: 24),
          Text('Сеанси на $day', style: textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final s in movie.sessions)
            Card(
              child: ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(s.time),
                subtitle: Text('Зал ${s.hall}, ${s.price} грн'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context
                    .go('/movies/${movie.id}/session/${s.id}?date=$day'),
              ),
            ),
        ],
      ),
    );
  }
}
