typedef StringMap = Map<String, String>; // 기본적으로 C의 typedef와 동일.

String ReturnSomething(StringMap MapData) {
  return "${MapData["name"]}"; // 전달받은 MapData에 "name" key가 없을 경우 null
}

String return_wow() => "wow"; // 반환값이 있는 함수가 한줄일 때 가능
int add_two_numbers(int a, int b) => a + b;

List<int> swap(List<int> arr, int swap_index1, int swap_index2) {
  int temp = arr[swap_index1];
  arr[swap_index1] = arr[swap_index2];
  arr[swap_index2] = temp;
  return arr;
}

void SayHello(String name) {
  print("Hello, $name!");
}

String sayHello2(
    /* parameters를 {} 로 감싸면 named paramters 처리됨. */
    {String name = 'kopeng',
    /* default value - default value는 named prarameters or optional positional parameters 에서만 사용 가능함*/
    int age = 17,
    String country = 'korea'}) {
  return "Hello, $name! You are $age years old and you came from $country!";
}

String sayHello3(
    {required String name,
    required int age,
    required String
        country}) /* required는 함수를 호출했을 때 이 parameter 값이 null 이라면 컴파일 하지 않는 기능이다. (만약 required이 안붙어 있으면 컴파일하게 되고 그러면 parameter값이 null인 경우에도 null값은 참조하게 된다...*/
{
  return "Hello, $name! You are $age years old and you came from $country!";
}

String sayHello4(String name, int age,
        [String country =
            'korea']) => // optional positional parameters - parameter에 [] 씨우기 (default value 사용가능)
    "Hello, $name! You are $age years old and you came from $country!";

String capitializeName(String? name) => name?.toUpperCase() ?? "NULL";
/* ?? 연산자 */
// A ?? B 에서 A가 불가능한 상황(A가 null)일 때 B 실행
// A != null ? A : B 와 같다.

void main() {
  SayHello("kopeng");

  var TestArray = [1, 2, 3, 4, 5];
  print(TestArray);
  swap(TestArray, 0, 3);
  print(TestArray);
  print(return_wow());
  print(add_two_numbers(1, 2));

/* positional parameters, named parameters */

  print(sayHello2(
    country: 'America', // 순서 상관 없다!!! -- very cool function
    age: 23,
  ));
  print(sayHello4('kopeng', 17, 'korea'));
  print(capitializeName('kopeng'));
  int? age;
  age ??= 17; // age가 null이면 17을 채워라.
  var testmap = {
    "name": "ppap",
    "test": "test",
  };
  print(ReturnSomething(testmap));
}
