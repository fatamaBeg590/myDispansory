import 'package:flutter/material.dart';
import '../models/prescription.dart';

class PrescriptionService extends ChangeNotifier {
  final List<Prescription> _list = [];

  PrescriptionService() {
    _list.addAll([
      Prescription(id: 'rx1', patientId: 'P001', patientName: 'Alice Green', medicine: 'Paracetamol', quantity: 4),
      Prescription(id: 'rx2', patientId: 'P002', patientName: 'Bob Brown', medicine: 'Ibuprofen', quantity: 2),
      Prescription(id: 'rx3', patientId: 'P003', patientName: 'Charlie Black', medicine: 'Amoxicillin', quantity: 7),
    ]);
  }

  List<Prescription> searchByPatientId(String patientId) {
    if (patientId.isEmpty) return [];
    return _list.where((p) => p.patientId.toLowerCase() == patientId.toLowerCase()).toList();
  }

  List<Prescription> all() => List.unmodifiable(_list);
}
