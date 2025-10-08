import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/prescription.dart';
import '../models/medicine.dart';
import '../services/stock_service.dart';
import '../services/log_service.dart';
import '../services/auth_service.dart';
import '../models/log_entry.dart';
import '../widgets/app_scaffold.dart';

class DispenseScreen extends StatefulWidget {
  final Prescription prescription;
  const DispenseScreen({required this.prescription, super.key});

  @override
  State<DispenseScreen> createState() => _DispenseScreenState();
}

class _DispenseScreenState extends State<DispenseScreen> {
  String? _selectedId;
  int _qty = 1;
  String? _message;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final stock = Provider.of<StockService>(context, listen: false);
      final orig = stock.getByName(widget.prescription.medicine);
      setState(() {
        _selectedId = orig?.id;
        _qty = widget.prescription.quantity > 0 ? 1 : 1;
      });
    });
  }

  void _confirm() {
    final stock = Provider.of<StockService>(context, listen: false);
    final log = Provider.of<LogService>(context, listen: false);
    final auth = Provider.of<AuthService>(context, listen: false);
    final user = auth.currentUser;
    if (user == null) {
      setState(() => _message = 'No user logged in');
      return;
    }
    if (_selectedId == null) {
      setState(() => _message = 'Select a medicine to dispense');
      return;
    }
    final med = stock.getById(_selectedId!);
    if (med == null) {
      setState(() => _message = 'Medicine not found');
      return;
    }
    final err = stock.dispenseById(med.id, _qty);
    if (err != null) {
      setState(() => _message = err);
      return;
    }

    final entry = LogEntry(
      dispenserId: user.id,
      dispenserName: user.name,
      medicine: med.name,
      quantity: _qty,
      time: DateTime.now(),
    );
    log.addLog(entry);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Dispensed $_qty x ${med.name}')));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final stock = Provider.of<StockService>(context);
    final orig = stock.getByName(widget.prescription.medicine);
    final alternatives = stock.suggestAlternativesByName(widget.prescription.medicine);

    return AppScaffold(
      title: 'Dispense',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Patient: ${widget.prescription.patientName} • ID: ${widget.prescription.patientId}', style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Prescribed: ${widget.prescription.medicine} • Requested Qty: ${widget.prescription.quantity}'),
            const Divider(height: 20),
            if (orig == null) ...[
              const Text('Prescribed medicine not found in stock.', style: TextStyle(color: Colors.red)),
              const SizedBox(height: 8),
              const Text('Suggested alternatives:'),
              const SizedBox(height: 8),
              for (var a in alternatives) RadioListTile<String>(
                value: a.id,
                groupValue: _selectedId,
                title: Text('${a.name} (Stock: ${a.stock})'),
                onChanged: (v) => setState(() => _selectedId = v),
              ),
            ] else ...[
              Text('Stock for ${orig.name}: ${orig.stock}'),
              if (orig.stock < widget.prescription.quantity) ...[
                const SizedBox(height: 8),
                const Text('Not enough stock. Alternatives:'),
                for (var a in alternatives) RadioListTile<String>(
                  value: a.id,
                  groupValue: _selectedId,
                  title: Text('${a.name} (Stock: ${a.stock})'),
                  onChanged: (v) => setState(() => _selectedId = v),
                ),
              ],
            ],
            const SizedBox(height: 12),
            const Text('Choose medicine to dispense:'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedId,
              hint: const Text('Select medicine'),
              items: stock.all.map((m) => DropdownMenuItem(value: m.id, child: Text('${m.name} (Stock: ${m.stock})'))).toList(),
              onChanged: (v) => setState(() => _selectedId = v),
            ),
            const SizedBox(height: 12),
            Row(
                children: [
                  const Text('Quantity:'),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Slider(
                      value: _qty.toDouble(),
                      min: 1,
                      max: 50,
                      divisions: 50,
                      label: '$_qty',
                      onChanged: (v) => setState(() => _qty = v.toInt()),
                    ),
                  ),
                  Text('$_qty'),
                ],
              ),
            if (_message != null) Padding(padding: const EdgeInsets.only(top:8.0), child: Text(_message!, style: const TextStyle(color: Colors.red))),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: ElevatedButton(onPressed: _confirm, child: const Text('Confirm Dispense'))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
