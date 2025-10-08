class Prescription {
  final String id;
  final String patientId;
  final String patientName;
  final String medicine;
  final int quantity;

  Prescription({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.medicine,
    required this.quantity,
  });
}
