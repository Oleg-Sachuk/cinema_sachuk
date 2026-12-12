class Ticket {
  final String movieTitle;
  final String date;
  final String time;
  final int hall;
  final List<String> seats;
  final int total;

  const Ticket({
    required this.movieTitle,
    required this.date,
    required this.time,
    required this.hall,
    required this.seats,
    required this.total,
  });
}
