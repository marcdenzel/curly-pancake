import 'package:args/args.dart';
import 'dart:io';

//
import 'package:employee_payroll_system/Admin.dart';
import 'package:employee_payroll_system/Employee.dart';

//main interface ng program
//eto yung menu para sa admin

//Global Variables
//container for the admin and the employee obj
List<Admin> adminList = [];
List<Employee> employeeList = [];

void main() {
  stdout.write("############# Employee Payroll System #############");
  //local variables
  int input;
  bool program = true;

  // main menu

  do {
    try {
      stdout.writeln();
      stdout.writeln("Main menu");
      stdout.writeln();
      print("[1] Admin");
      print("[2] Employee");
      print("[3] to exit");
      input = int.parse(stdin.readLineSync()!);

      switch (input) {
        //for the admin
        case 1:
          //admin obj
          //var admin = new Admin(12 , Admin ,"********");

          stdout.writeln();
          stdout.writeln("[R] to Register as an Admin:");
          stdout.writeln("[L] to Login as an Admin:");
          stdout.writeln("[S] to show Admins");
          stdout.writeln("[E] to exit:");

          String options = stdin.readLineSync()!.toLowerCase();
          //register in admin
          if (options == 'r') {
            stdout.write("Admin ID: ");
            int adminID = int.parse(stdin.readLineSync()!);
            //checks if the duplicate id exist
            bool isDuplicateID = checkAdminID(adminID);

            if (isDuplicateID == true) {
              break;
            }

            stdout.write("Name: ");
            String adminName = stdin.readLineSync()!;

            stdout.write("Pass: ");
            String adminPass = stdin.readLineSync()!;

            var admins = Admin(adminID, adminName, adminPass);

            stdout.write("Admin account successfully created!");
            adminList.add(admins);

            stdout.writeln();
          } else if (options == 'l') {
            //logic to check if the admin id already exist
            logInAdmin();
          } else if (options == 'e') {
            stdout.writeln("Admin account terminated");
            return;
          } else if (options == 's') {
            showAllAdmin();
          }

          //loop for the admin interface
          bool programLoop = true;

          stdout.writeln();
          stdout.writeln("*******Menu for Admins*******");
          stdout.writeln();

          while (programLoop) {
            stdout.writeln();
            print("[1] to add an employee");
            print("[2] to delete an employee");
            print("[3] to view all employee");
            print("[4] to edit an employee");
            print("[5] to exit");

            int choice = int.parse(stdin.readLineSync()!);

            switch (choice) {
              case 1:
                addEmployee();
                break;
              case 2:
                deleteEmployee();
                break;
              case 3:
                viewAllEmployee();
                break;

              case 4:
                editEmployee();
                break;

              case 5:
                programLoop = false;
                stdout.write("Exiting!!!!!! \n Redirecting to the main menu");
                break;

              default:
                stdout.writeln("Wrong Input!");
            }
          }

          break;
        case 2:
          stdout.writeln();
          //employee obj
          // addEmployee();
          stdout.writeln("==========EMPLOYEE==========");
          //for logging  in for the employee
          stdout.writeln();
          stdout.write("[R] to register");
          stdout.write("[L] to login");
          String choice = stdin.readLineSync()!.toLowerCase();

          if (choice == "r") {
            registerEmployee();
            break;
          } else if (choice == 'y') {
            logInEmployee();
            break;
          }
          break;
        case 3:
          stdout.writeln();
          program = false;
          stdout.write("Exitingg!!!!!!");
          break;
        default:
          stdout.write("Wrong input \n Try again!!!!!1");
      }
    } catch (e) {
      stdout.writeln("Input Mismatch");
    }
  } while (program);
}

//functions
void addEmployee() {
  bool noAdmin = false;
  if (adminList.isEmpty) {
    stdout.writeln("Theres no admin available");
    noAdmin = true;
  }
  try {
    //  Admin(this._adminID, this._name, this._pass);
    stdout.writeln("==========EMPLOYEE==========");

    stdout.write("ID: ");
    int employeeID = int.parse(stdin.readLineSync()!);

    bool isDuplicate = checkEmployeeID(employeeID);

    if (isDuplicate) {
      return;
    }

    stdout.write("Name: ");
    String employeeName = stdin.readLineSync()!;

    stdout.write("Position: ");
    String jobPosition = stdin.readLineSync()!;

    //em means employer tinatamad na ko mag type
    stdout.write("Password: ");
    String emPassword = stdin.readLineSync()!;

    stdout.write("Salary: ");
    double emSalary = double.parse(stdin.readLineSync()!);

    //true or false lng to
    stdout.write("Status: "); //eto yung bayad na ba sila or hindi pa
    bool isEmployeePaid = bool.parse(stdin.readLineSync()!);

    //employee object
    var employees = Employee(
      employeeID,
      employeeName,
      jobPosition,
      emPassword,
      emSalary,
      isEmployeePaid,
    );
    stdout.write("Employee account successfully created!");
    employeeList.add(employees);
    stdout.writeln();
  } catch (e) {
    stdout.write("Input Error");
  }
}

// int employeeID,
//     String employeeName,
//     String position,
//     String password,
//     double salary,
//     bool isPaid,
//method to delete an employee
void deleteEmployee() {
  try {
    bool isEmpty = false;
    if (employeeList.isEmpty) {
      stdout.write("Empty Records");
      isEmpty = true;
      stdout.writeln();
      return;
    }

    bool isFound = false;

    stdout.writeln();
    stdout.write("Enter Employee id: ");
    int id = int.parse(stdin.readLineSync()!);

    for (var employee in employeeList) {
      if (id == employee.getID()) {
        stdout.write("The employee was removed in the system!!!!!");
        employeeList.remove(employee);
        isFound = true;

        stdout.writeln();
        break;
      }
      stdout.write("Employee ID not existing!!!");
      continue;
    }
  } catch (e) {
    stdout.writeln("ID not valid");
  }
}

//method to view all the employees
void viewAllEmployee() {
  if (employeeList.isEmpty) {
    stdout.write("Empty Records");
    stdout.writeln();
    return;
  }

  for (var employee in employeeList) {
    employee.displayInfo();
  }
}

//make an update for an entire employee like
void editEmployee() {
  try {
    if (employeeList.isEmpty) {
      stdout.writeln("No employee records found!");
      return;
    }

    stdout.write("Enter Employee ID to edit: ");
    int id = int.parse(stdin.readLineSync()!);

    // find the employee
    Employee? foundEmployee;
    for (var employee in employeeList) {
      if (id == employee.getID()) {
        foundEmployee = employee;
        break;
      }
    }

    if (foundEmployee == null) {
      stdout.writeln("Employee ID not found!");
      return;
    }

    bool editing = true;

    while (editing) {
      stdout.writeln("\n======= Edit Employee Menu =======");
      stdout.writeln("[1] Edit Name");
      stdout.writeln("[2] Edit Position");
      stdout.writeln("[3] Edit Salary");
      stdout.writeln("[4] Edit Paid Status");
      stdout.writeln("[5] Exit Edit Menu");

      stdout.write("Enter your choice: ");
      int choice = int.parse(stdin.readLineSync()!);

      switch (choice) {
        case 1:
          stdout.write("Enter new name: ");
          foundEmployee.setEmployeeName(stdin.readLineSync()!);
          stdout.writeln("Name updated successfully.");
          break;
        case 2:
          stdout.write("Enter new position: ");
          foundEmployee.setPosition(stdin.readLineSync()!);
          stdout.writeln("Position updated successfully.");
          break;
        case 3:
          stdout.write("Enter new salary: ");
          foundEmployee.setSalary(double.parse(stdin.readLineSync()!));
          stdout.writeln("Salary updated successfully.");
          break;
        case 4:
          stdout.write("Is employee paid? (true/false): ");
          String input = stdin.readLineSync()!.toLowerCase();

          bool isPaid = (input == "true");

          foundEmployee.setIsPaid(isPaid);
          stdout.writeln("Paid status updated successfully.");
          break;
        case 5:
          stdout.writeln("Exiting edit menu...");
          editing = false;

          break;
        default:
          stdout.writeln("Invalid choice. Try again.");
      }
    }
  } catch (e) {
    stdout.writeln("Input error: ");
  }
}

//checks if the duiplicate em Id exist
bool checkEmployeeID(int employeeID) {
  Employee foundEmployee;
  bool isFound = false;

  for (int i = 0; i < employeeList.length; i++) {
    if (employeeID == employeeList[i].getID()) {
      foundEmployee = employeeList[i];
      stdout.writeln("EmployeeID already exist!");
      return isFound = true;
    }
  }
  return isFound;
}

//checks i
bool checkAdminID(int adminID) {
  bool isFound = false;
  Admin? foundAdmin;
  for (int i = 0; i < adminList.length; i++) {
    if (adminID == adminList[i].getAdminID()) {
      foundAdmin = adminList[i];
      stdout.writeln("Admin ID already exist!");
      return isFound = true;
    }
  }
  return isFound;
}

void logInAdmin() {
  if (adminList.isEmpty) {
    stdout.writeln("No admin account was found");
    return;
  }

  bool isFound = false;

  stdout.writeln();
  stdout.write("Enter adminID: ");
  int inputtedID = int.parse(stdin.readLineSync()!);

  Admin? findAdminID;
  for (var admin in adminList) {
    if (inputtedID == admin.getAdminID()) {
      findAdminID = admin;
      stdout.writeln("Admin account found!");
      stdout.writeln();
      isFound = true;
      stdout.write("Admin username:");
      String loginName = stdin.readLineSync()!.toLowerCase();

      stdout.write("Admin password");
      String loginPass = stdin.readLineSync()!;

      if (findAdminID.getAdminName().toLowerCase() == loginName &&
          findAdminID.getAdminPass() == loginPass) {
        //logic
        stdout.writeln();
        stdout.write("Login successfully");
        stdout.writeln();
        return;
      } else {
        stdout.writeln("Admin username and password do not match");
        return;
      }
    } else {
      stdout.writeln("Admin Id dont exist");
      isFound = false;
      stdout.writeln();
      break;
    }
  }

  return;
}

void registerEmployee() {
  stdout.writeln();

  stdout.write("Employee ID: ");
  int emID = int.parse(stdin.readLineSync()!);
  bool isDuplicate = checkEmployeeID(emID);

  if (isDuplicate == true) {
    stdout.writeln("Employee ID already exist \n Pick another!");
    return;
  }
  stdout.writeln("==========Register For Employee==========");
  stdout.writeln();
  stdout.write("ID: ");
  int employeeID = int.parse(stdin.readLineSync()!);

  stdout.write("Name: ");
  String employeeName = stdin.readLineSync()!;

  stdout.write("Position: ");
  String jobPosition = stdin.readLineSync()!;

  //em means employer tinatamad na ko mag type
  stdout.write("Password: ");
  String emPassword = stdin.readLineSync()!;

  var employees = Employee(
    employeeID,
    employeeName,
    jobPosition,
    emPassword,
    0,
    false,
  );

  stdout.write("Employee acc successfully created!");
  employeeList.add(employees);

  stdout.writeln();
}

void logInEmployee() {
  stdout.write("ID: ");
  int employeeID = int.parse(stdin.readLineSync()!);

  stdout.write("Name: ");
  String employeeName = stdin.readLineSync()!;

  stdout.write("Position: ");
  String jobPosition = stdin.readLineSync()!;

  //em means employer tinatamad na ko mag type
  stdout.write("Password: ");
  String emPassword = stdin.readLineSync()!;

  //employee object
  // 0 is for the default Salary value
  //Status default is false
  var employees = Employee(
    employeeID,
    employeeName,
    jobPosition,
    emPassword,
    0,
    false,
  );

  stdout.write("Employee acc successfully created!");
  employeeList.add(employees);
}

void showAllAdmin() {
  if (adminList.isEmpty) {
    stdout.writeln("No available admin");
    return;
  }
  for (var admins in adminList) {
    admins.displayInfo();
  }
}
