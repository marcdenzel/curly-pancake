import 'package:args/args.dart';

import 'dart:io';
import 'Admin.dart';

//inheriting from the admin
class Employee extends Admin {
  int _employeeID = 0;
  String _employeeName;
  String _password;
  String _position;
  bool _isPaid;
  double _salary;

  //constructor
  Employee(
    int employeeID,
    String employeeName,
    String position,
    String password,
    double salary,
    bool isPaid,
  ) : _employeeID = employeeID,
      _employeeName = employeeName,
      _password = password,
      _position = position,
      _isPaid = isPaid,
      _salary = salary,
      super(employeeID++, employeeName, password);

  //setters and getters

  void setID(int employeeID) {
    _employeeID = employeeID;
  }

  int getID() {
    return _employeeID;
  }

  void setEmployeeName(String employeeName) {
    _employeeName = employeeName;
  }

  String getEmployeeName() {
    return _employeeName;
  }

  void setPosition(String position) {
    _position = position;
  }

  String getPosition() {
    return _position;
  }

  void setPassword(String password) {
    _password = password;
  }

  String getPassword() {
    return _password;
  }

  void setSalary(double salary) {
    _salary = salary;
  }

  double getSalary() {
    return _salary;
  }

  void setIsPaid(bool isPaid) {
    _isPaid = isPaid;
  }

  bool getPaid() {
    return _isPaid;
  }

  //polymorphism to override from the parent
  @override
  void displayInfo() {
    stdout.write(
      "Employee ID: ${getID()} \n Employee Name: ${getEmployeeName()} \n Salary:  ${getSalary()} \n Position: ${getPosition()} \n Paid: ${getPaid()}  \n ------------- \n",
    );
  }
}
