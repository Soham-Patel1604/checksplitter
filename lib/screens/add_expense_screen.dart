import 'package:flutter/material.dart';
import '../models/person.dart';
import '../logic/calculator.dart';
import 'settlement_screen.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final List<Person> members = [];

  final nameController = TextEditingController();
  final paidController = TextEditingController();
  final consumedController = TextEditingController();

  void addMember() {
    final name = nameController.text.trim();
    if (name.isEmpty) return;

    final paid = double.tryParse(paidController.text) ?? 0;
    final consumed = double.tryParse(consumedController.text) ?? 0;

    // 🔥 FIX: Merge same-name persons
    final existing = members.where(
      (p) => p.name.toLowerCase() == name.toLowerCase(),
    );

    if (existing.isNotEmpty) {
      existing.first.paid += paid;
      existing.first.consumed += consumed;
    } else {
      members.add(
        Person(
          name: name,
          paid: paid,
          consumed: consumed,
        ),
      );
    }

    nameController.clear();
    paidController.clear();
    consumedController.clear();

    setState(() {});
  }

  void calculate() {
    calculateBalances(members);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettlementScreen(members: members),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: consumedController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Consumed Amount'),
            ),
            TextField(
              controller: paidController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Paid Amount'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addMember,
              child: const Text('Add / Merge Person'),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: members.length,
                itemBuilder: (_, i) {
                  final p = members[i];
                  return ListTile(
                    title: Text(p.name),
                    subtitle: Text(
                      'Paid ₹${p.paid} | Consumed ₹${p.consumed}',
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: members.isEmpty ? null : calculate,
              child: const Text('Calculate Settlement'),
            ),
          ],
        ),
      ),
    );
  }
}
