import 'package:material_ui/material_ui.dart';

import '../models/app_user.dart';
import '../models/ticket.dart';

class AuthState extends ChangeNotifier {
  AppUser? _user;

  AppUser? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isAdmin => _user?.isAdmin ?? false;

  void login(String name, {bool isAdmin = false}) {
    _user = AppUser(name: name, isAdmin: isAdmin);
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}

class TicketsState extends ChangeNotifier {
  final List<Ticket> _tickets = [];

  List<Ticket> get tickets => List.unmodifiable(_tickets);

  void buy(Ticket ticket) {
    _tickets.add(ticket);
    notifyListeners();
  }
}

final auth = AuthState();
final ticketsState = TicketsState();

String formatDate(DateTime date) {
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '${date.year}-$m-$d';
}
