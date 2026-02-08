import '../models/person.dart';

void calculateBalances(List<Person> members) {
  for (var p in members) {
    p.balance = p.paid - p.consumed;
  }
}

List<String> settleExpenses(List<Person> members) {
  final receivers = members.where((p) => p.balance > 0).toList();
  final payers = members.where((p) => p.balance < 0).toList();

  List<String> result = [];
  int i = 0, j = 0;

  while (i < payers.length && j < receivers.length) {
    double amount =
        (-payers[i].balance < receivers[j].balance)
            ? -payers[i].balance
            : receivers[j].balance;

    result.add(
      '${payers[i].name} pays ₹${amount.toStringAsFixed(2)} to ${receivers[j].name}',
    );

    payers[i].balance += amount;
    receivers[j].balance -= amount;

    if (payers[i].balance == 0) i++;
    if (receivers[j].balance == 0) j++;
  }

  return result;
}
