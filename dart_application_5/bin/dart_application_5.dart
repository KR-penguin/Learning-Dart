abstract class Human {
  String name;
  int age;
  double height;

  void walk();

  Human({required this.name, required this.age, required this.height});
}

class Player extends Human {
  Team team;
  int xp;

  Player({
    required String name,
    required this.team,
    required int age,
    required this.xp,
    required double height,
  }) : super(name: name, age: age, height: height);

  void walk() {
    print("I'm walking now");
  }
}

enum Team {
  red,
  blue,
}

void main() {
  var SpiderMan = Player(
      name: "Spider man", team: Team.blue, age: 17, xp: 200, height: 50.4);
  var SpooderMan = SpiderMan
    ..age = 18
    ..name = "SPIIIDER"
    ..team = Team.red
    ..xp = 20 // Cascade Operator
    ..walk();
}
