import 'package:flutter/material.dart';
import '../models/log_entry.dart';

class LogService extends ChangeNotifier {
  final List<LogEntry> _entries = [];

  List<LogEntry> get entries => List.unmodifiable(_entries);

  void addLog(LogEntry e) {
    _entries.insert(0, e);
    notifyListeners();
  }
}
