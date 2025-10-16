import 'package:args/args.dart';

//para sa abstraction
abstract class Person {
  String? name;

  void displayInfo() {
    print("Hello my name is: $name");
  }
}

class Manager extends Person {
  @override
  String? name;
  String? role;
  @override
  displayInfo() {
    print("My name is $name \n Im a $role");
  }
}
