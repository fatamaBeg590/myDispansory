import 'package:flutter/material.dart';
import '../models/medicine.dart';

class StockService extends ChangeNotifier {
  final Map<String, Medicine> _meds = {};

  StockService() {
    _add(Medicine(id: 'paracetamol', name: 'Paracetamol', category: 'analgesic', stock: 50));
    _add(Medicine(id: 'ibuprofen', name: 'Ibuprofen', category: 'analgesic', stock: 0));
    _add(Medicine(id: 'aspirin', name: 'Aspirin', category: 'analgesic', stock: 20));
    _add(Medicine(id: 'amoxicillin', name: 'Amoxicillin', category: 'antibiotic', stock: 15));
  }

  void _add(Medicine m) => _meds[m.id] = m;

  List<Medicine> get all => _meds.values.toList();

  Medicine? getById(String id) => _meds[id];

  Medicine? getByName(String name) {
    try {
      return _meds.values.firstWhere((m) => m.name.toLowerCase() == name.toLowerCase());
    } catch (e) {
      return null;
    }
  }

  List<Medicine> suggestAlternativesByName(String name) {
    final orig = getByName(name);
    if (orig == null) return [];
    return _meds.values.where((m) => m.category == orig.category && m.name != orig.name && m.stock > 0).toList();
  }

  String? dispenseById(String id, int qty) {
    final m = getById(id);
    if (m == null) return 'Medicine not found';
    if (qty <= 0) return 'Quantity must be > 0';
    if (m.stock < qty) return 'Insufficient stock';
    m.stock -= qty;
    notifyListeners();
    return null;
  }

  void restock(String id, int amount) {
    final m = getById(id);
    if (m != null) {
      m.stock += amount;
      notifyListeners();
    }
  }
}
