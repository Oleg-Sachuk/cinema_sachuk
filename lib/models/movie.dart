class Session {
  final String id;
  final String time;
  final int hall;
  final int price;

  const Session({
    required this.id,
    required this.time,
    required this.hall,
    required this.price,
  });
}

class Movie {
  final String id;
  final String title;
  final String genre;
  final int duration;
  final String age;
  final String description;
  final List<int> weekdays;
  final List<Session> sessions;

  const Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.duration,
    required this.age,
    required this.description,
    required this.weekdays,
    required this.sessions,
  });

  bool showsOn(DateTime date) => weekdays.contains(date.weekday);

  Session? findSession(String id) {
    for (final s in sessions) {
      if (s.id == id) {
        return s;
      }
    }
    return null;
  }
}
