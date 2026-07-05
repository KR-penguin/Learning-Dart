void main() {
  print("Hello, World!\n");

  var name = 'kopeng';
  String name2 = 'kopeng';
  /* Type = int, Float, Double, String, Bool */

  int age = 17;
  print(age);

  var test; // Dynamic Type
  test = 'kopeng';
  test = 12;
  test = false;

  print(test);

  dynamic hipop;
  hipop = false;
  hipop = 12;

  print(hipop);

  int num2 = 13; // --  Non-Nullable Variable
  // num2 = null; -- error

  int? num = 12; // -- Nullable Variable
  num = null;
  /*

  num?.~~~

  */

  print(num);

  final int number = 1235; // 변수 수정 불가능
  late final int number3;
  number3 = 12512;
  print(number);

  const int number2 = 123562; // 상수

  /*
  final과 const는 둘 다 나중에 변경될 수 없는 상수를 선언한다는 점에서는 같다.
  그러나 const의 경우에는 컴파일 될 때 이미 값을 알고 있어야 한다.
  즉, api를 통해 값을 가져오거나 사용자가 직접 값을 입력해야하는 상황에서는 const는 어울리지 않는다.
  그럴때는 final이나 var를 사용하는 것이 더 적절하다.
  */
}
