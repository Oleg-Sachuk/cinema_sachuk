import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/movies_data.dart';
import '../models/ticket.dart';
import '../state/app_state.dart';

class SessionScreen extends StatefulWidget {
  final String movieId;
  final String sessionId;
  final String? date;

  const SessionScreen({
    super.key,
    required this.movieId,
    required this.sessionId,
    this.date,
  });

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  List<String> _seats = [];

  Future<void> _chooseSeats() async {
    final seats = await context.push<List<String>>(
      '/movies/${widget.movieId}/session/${widget.sessionId}/seats',
    );
    if (!mounted || seats == null) {
      return;
    }
    setState(() {
      _seats = seats;
    });
  }

  @override
  Widget build(BuildContext context) {
    final movie = findMovie(widget.movieId);
    final session = movie?.findSession(widget.sessionId);
    if (movie == null || session == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Сеанс')),
        body: const Center(child: Text('Сеанс не знайдено')),
      );
    }

    final day = widget.date ?? formatDate(DateTime.now());
    final total = _seats.length * session.price;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Сеанс')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(movie.title, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('$day, ${session.time}, зал ${session.hall}'),
          Text('Ціна квитка: ${session.price} грн'),
          const SizedBox(height: 24),
          Text('Обрані місця', style: textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(_seats.isEmpty ? 'Місця ще не обрані' : _seats.join(', ')),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _chooseSeats,
            icon: const Icon(Icons.event_seat),
            label: const Text('Обрати місця'),
          ),
          const SizedBox(height: 24),
          Text('Разом: $total грн', style: textTheme.titleMedium),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _seats.isEmpty
                ? null
                : () {
                    ticketsState.buy(
                      Ticket(
                        movieTitle: movie.title,
                        date: day,
                        time: session.time,
                        hall: session.hall,
                        seats: _seats,
                        total: total,
                      ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Квиток куплено')),
                    );
                    context.go('/tickets');
                  },
            child: const Text('Купити квиток'),
          ),
        ],
      ),
    );
  }
}
