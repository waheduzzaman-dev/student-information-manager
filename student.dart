import 'person.dart';

class Student implements Person {
  String _name;
  String _id;
  int _age;

  Student(this._name, this._id, this._age);

  String get name => _name;
  String get id => _id;
  int get age => _age;

  set name(String value) => _name = value;
  set id(String value) => _id = value;
  set age(int value) => _age = value;

  @override
  void displayInfo() {
    print("Name : $_name");
    print("ID   : $_id");
    print("Age  : $_age");
    print("---------------------");
  }
}
