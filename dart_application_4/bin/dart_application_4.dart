class Player {
  String? name; // class에서 멤버변수를 선언할 때는 타입명시를 꼭 해줘야 한다.
  /* 기본적으로 변수, 함수를 선언하면 public이지만,
     이름앞에 _를 붙이면 private으로 선언된다. */
  /* 가장 중요한 것은 private의 범위가 class가 아니라 file이라는 것이다! */
  int? _age;

  void sayHello() {
    print("Hi, my name is $name");
    // ${this.name} -- 하지만 this 안쓰는 것을 권장 (같은 이름의 변수가 같은 Block안에 있으면 어쩔 수 없고)
  }
}

class Car {
  /*
  late final int cc;
  late final String name;

  Car(int cc, String name) {
    this.cc = cc;
    this.name = name;
  }
  이렇게 작성 할 수도 있지만,
  */

  int cc;
  String name;
  Car(this.cc, this.name); // -- 첫번째 매개변수가 cc, 두번째 매개변수가 name이 된다는 뜻
}

class Penguin {
  int age, iq;
  late String name, team;

  Penguin({required this.age, required this.name, required this.iq});
  // named parameters로 properties 초기화

  Penguin.createBlue({
    required String name,
    required int age,
  })  : this.name = name,
        this.age = age,
        this.team = "blue",
        this.iq = 70;
}

class SuperHero {
  late String name;
  late int power, age;

  SuperHero.fromJSON(Map<String, dynamic> Data)
      : this.name = Data["name"],
        this.age = Data["age"],
        this.power = Data["power"];

  void sayHello() {
    print("Hi, my name is $name, I'm $age years old and my power is $power\n");
  }
}

void main() {
  var Kopeng = Player(); // new Player(); 도 가능
  Kopeng.sayHello();
  Kopeng._age = 17;

  var Benz = Car(150, "HOBBY");
  var KoreaPenguin = Penguin(age: 12, name: "PING", iq: 142);

  var BluePenguin = Penguin.createBlue(name: "Ths Blue one", age: 12);

  var SuperHere = [
    {
      "name": "spider man",
      "age": 17,
      "power": 90,
    },
    {
      "name": "iron man",
      "age": 27,
      "power": 99,
    },
    {
      "name": "bat man",
      "age": 30,
      "power": 20,
    },
  ];
  SuperHere.forEach((DataJSON) {
    var Hero = SuperHero.fromJSON(DataJSON);
    Hero.sayHello();
  });
}
