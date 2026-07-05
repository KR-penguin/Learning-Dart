enum Team {
  red,
  blue,
  green,
}

class Human {
  String? name;
  Human(String name) {
    this.name = name;
  }

  void SayHello() {
    print("Hello, My name is $name");
  }
}

mixin strong {
  final double strength = 100.12;
}

mixin Quick {
  void runfast() {
    print("Ruuuun!!");
  }
}

class Player extends Human with strong, Quick {
  Team team;

  Player({
    required String name,
    required this.team,
  }) : super(name);

  @override
  void SayHello() {
    super.SayHello();
    print("And My team is $team");
  }
}

void main() {
  var Kopeng = Player(name: "Kopeng", team: Team.blue);
  Kopeng.SayHello();
  print("${Kopeng.strength}");
  Kopeng.runfast();
}
