import 'package:flutter/material.dart';
import '../models/person.dart';
import '../logic/calculator.dart';

class SettlementScreen extends StatelessWidget {
  final List<Person> members;

  const SettlementScreen({super.key, required this.members});

  @override
  Widget build(BuildContext context) {
    final results = settleExpenses(members);

    return Scaffold(
      appBar: AppBar(title: const Text('Settlement')),
      body: results.isEmpty
          ? const Center(child: Text('All settled 🎉'))
          : ListView.builder(
              itemCount: results.length,
              itemBuilder: (_, i) {
                return ListTile(
                  leading: const Icon(Icons.currency_rupee),
                  title: Text(results[i]),
                );
              },
            ),
    );
  }
}
