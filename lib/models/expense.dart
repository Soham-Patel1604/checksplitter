import 'person.dart';

class Expense {
  String title;
  List<Person> members;

  Expense({
    required this.title,
    required this.members,
  });
}
