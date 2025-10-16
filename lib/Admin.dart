import 'package:args/args.dart'; // import para sa package para magkakasama codes

//eto na ung pinaka parent class
//meron na tong konting encapsulate
class Admin {
  //porperties
  int _adminID;
  String _name;
  String _pass;

  //constructor
  Admin(this._adminID, this._name, this._pass);

  //setter and getters
  void setAdminID(int adminID) {
    _adminID = adminID;
  }

  int getAdminID() {
    return _adminID;
  }

  void setAdminName(String name) {
    _name = name;
  }

  String getAdminName() {
    return _name;
  }

  void setAdminPass(String pass) {
    _pass = pass;
  }

  String getAdminPass() {
    return _pass;
  }

  void displayInfo() {
    print(
      "Admin ID: ${getAdminID()} \n Admin Name: ${getAdminName()} \n ===========",
    );
  }
}
