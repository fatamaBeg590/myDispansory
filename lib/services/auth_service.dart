import 'package:flutter/material.dart';

class User {
  final String id;
  final String email;
  final String password;
  final String name;

  User({required this.id, required this.email, required this.password, required this.name});
}

class AuthService extends ChangeNotifier {
  final Map<String, User> _users = {};
  User? _current;

  AuthService() {
    // seeded dispenser
    final demo = User(id: 'disp1', email: 'disp1@disp.local', password: 'disp123', name: 'Dispensary Joe');
    _users[demo.email] = demo;
  }

  User? get currentUser => _current;

  String? login(String email, String password) {
    final u = _users[email];
    if (u == null) return 'User not found';
    if (u.password != password) return 'Incorrect password';
    _current = u;
    notifyListeners();
    return null;
  }

  void logout() {
    _current = null;
    notifyListeners();
  }


  String? createDispenser(String email, String password, String name) {
    if (email.isEmpty || password.isEmpty || name.isEmpty) return 'Fill all fields';
    if (_users.containsKey(email)) return 'Email exists';
    final id = 'disp_${_users.length + 1}';
    _users[email] = User(id: id, email: email, password: password, name: name);
    notifyListeners();
    return null;
  }

  List<User> allDispensers() => _users.values.toList();
}
