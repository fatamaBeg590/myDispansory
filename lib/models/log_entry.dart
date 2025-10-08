class LogEntry {
  final String dispenserId;
  final String dispenserName;
  final String medicine;
  final int quantity;
  final DateTime time;

  LogEntry({
    required this.dispenserId,
    required this.dispenserName,
    required this.medicine,
    required this.quantity,
    required this.time,
  });
}
