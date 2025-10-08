import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/prescription_service.dart';
import '../services/auth_service.dart';
import 'dispense_screen.dart';
import '../models/prescription.dart';
import '../widgets/app_scaffold.dart';

class PrescriptionSearchScreen extends StatefulWidget {
  const PrescriptionSearchScreen({super.key});

  @override
  State<PrescriptionSearchScreen> createState() => _PrescriptionSearchScreenState();
}

class _PrescriptionSearchScreenState extends State<PrescriptionSearchScreen> {
  final _idCtrl = TextEditingController();
  List<Prescription> _results = [];

  void _search() {
    final svc = Provider.of<PrescriptionService>(context, listen: false);
    setState(() {
      _results = svc.searchByPatientId(_idCtrl.text.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context);
    return AppScaffold(
      title: 'Prescriptions',
      actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            auth.logout();
            Navigator.of(context).popUntil((r) => r.isFirst);
          },
        )
      ],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Align(alignment: Alignment.centerLeft, child: Text('Logged in: ${auth.currentUser?.name ?? 'Unknown'}', style: const TextStyle(fontWeight: FontWeight.w600))),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: _idCtrl, decoration: const InputDecoration(labelText: 'Patient ID'))),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _search, child: const Text('Search')),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
                child: _results.isEmpty
                    ? const Center(child: Text('No prescriptions found'))
                    : ListView.builder(
                        itemCount: _results.length,
                        itemBuilder: (context, idx) {
                          final p = _results[idx];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              title: Text('${p.patientName} • ${p.medicine}'),
                              subtitle: Text('Patient ID: ${p.patientId} • Qty: ${p.quantity}'),
                              trailing: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => DispenseScreen(prescription: p)));
                                },
                                child: const Text('Dispense'),
                              ),
                            ),
                          );
                        },
                      )),
          ],
        ),
      ),
    );
  }
}
