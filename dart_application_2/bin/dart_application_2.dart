void main() {
  var GiveMeFive = true;

  num x = 0; // num은 int, double의 상위클래스로써 num type variable은 정수와 실수 모두 가능하다.

  var numbers = [1, 2, 3, 4];
  List<int> numbers1 = [
    1,
    2,
    3,
    4,
    5,
    if (GiveMeFive == true) 6,
    if (GiveMeFive == false) 7,
  ];
/*
  if (GiveMeFive == true) {
    numbers1.add(6);
  } else {
    numbers1.add(7);
  }
*/
  print("${numbers1.first}, ${numbers1.last}");

  var oldTech = ['C++', 'C'];
  var newTech = [
    'Dart',
    'Rust',
    'Flutter',
    for (var tech in oldTech) "THX $tech",
  ];

  print(newTech);

  var player = {
    // Map<String, Object> -- Object is any type
    'name': 'kopeng',
    'xp': 17,
    'superpower': false,
  };
  var family = {
    // Map<List<string>, bool>
    ['kopeng', 'jaylynn', 'mading']: false,
    ['mother', 'father', 'sister']: true,
  };

  var techs = [
    // List<Map<string, string>>
    {'super': 'Rust'},
    {'good': 'C++'},
  ];

  var TestList = [1, 2, 3, 4, 5]; // List<int>
  var TestSet = {1, 2, 3, 4, 5}; // Set<int> -- 중복없는 list (list보다 빠름)
  TestList.addAll([1, 2, 3]);
  TestSet.addAll({1, 2, 3});
  print("$TestList, $TestSet");
}
