import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/log_service.dart';
import '../widgets/app_scaffold.dart';

class LogsScreen extends StatelessWidget {
  const LogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final logs = Provider.of<LogService>(context);
    final entries = logs.entries;
    return AppScaffold(
      title: 'Dispense Logs',
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: entries.isEmpty ? const Center(child: Text('No dispense logs yet.')) :
        ListView.separated(
          itemCount: entries.length,
          separatorBuilder: (_,__)=> const Divider(),
          itemBuilder: (c,i){
            final e = entries[i];
            return ListTile(
              title: Text('${e.medicine} x${e.quantity}'),
              subtitle: Text('${e.dispenserName} • ${e.time.toLocal()}'),
            );
          }
        ),
      ),
    );
  }
}
