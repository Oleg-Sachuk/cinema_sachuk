import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/movies_data.dart';

const rows = ['A', 'B', 'C', 'D', 'E', 'F'];
const seatsInRow = 8;

class SeatsScreen extends StatefulWidget {
  final String movieId;
  final String sessionId;

  const SeatsScreen({
    super.key,
    required this.movieId,
    required this.sessionId,
  });

  @override
  State<SeatsScreen> createState() => _SeatsScreenState();
}

class _SeatsScreenState extends State<SeatsScreen> {
  final List<String> _selected = [];

  bool _isTaken(String seat) {
    final code = '${widget.movieId}${widget.sessionId}$seat'.codeUnits;
    var sum = 0;
    for (final c in code) {
      sum += c;
    }
    return sum % 5 == 0;
  }

  void _toggle(String seat) {
    setState(() {
      if (_selected.contains(seat)) {
        _selected.remove(seat);
      } else {
        _selected.add(seat);
      }
    });
  }

  Future<void> _askLeave() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Вийти без збереження?'),
        content: const Text('Обрані місця не будуть збережені.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Залишитись'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Вийти'),
          ),
        ],
      ),
    );
    if (leave == true && mounted) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final movie = findMovie(widget.movieId);
    final scheme = Theme.of(context).colorScheme;

    return PopScope<Object?>(
      canPop: _selected.isEmpty,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _askLeave();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Місця: ${movie?.title ?? ''}')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 24),
                color: scheme.primary,
              ),
              const SizedBox(height: 4),
              const Text('Екран'),
              const SizedBox(height: 24),
              for (final row in rows)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 20, child: Text(row)),
                      for (var n = 1; n <= seatsInRow; n++)
                        _seat(scheme, '$row$n'),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              const Text('Сірі місця вже зайняті'),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _selected.isEmpty
                      ? null
                      : () => context.pop(List<String>.of(_selected)),
                  child: Text('Підтвердити (${_selected.length})'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _seat(ColorScheme scheme, String seat) {
    final taken = _isTaken(seat);
    final selected = _selected.contains(seat);
    Color color = scheme.primaryContainer;
    if (taken) {
      color = scheme.outlineVariant;
    } else if (selected) {
      color = scheme.primary;
    }

    return Padding(
      padding: const EdgeInsets.all(3),
      child: InkWell(
        onTap: taken ? null : () => _toggle(seat),
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            seat.substring(1),
            style: TextStyle(
              fontSize: 12,
              color: selected ? scheme.onPrimary : scheme.onPrimaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}
