import '../util/util.dart';

class Container {
  Container(this.id);

  final int id;
  int occurrence = 0;

  @override
  String toString() {
    return "$id : $occurrence";
  }
}

void day1Start() {
  final inputLines = readLines("day_1/input.txt");

  final containers = listContainers(inputLines);

  final biggestIds = pickBiggest3(containers);

  final smallestIds = pickSmallest3(containers);

  final result1 = biggestIds[0].id * biggestIds[1].id * biggestIds[2].id;

  final result2 = smallestIds[0].id * smallestIds[1].id * smallestIds[2].id;

  printResult(1, 1, result1);
  printResult(1, 2, result2);
}

List<Container> listContainers(List<String> input) {
  final List<Container> result = [];
  for (String id in input) {
    var isOccured = false;
    for (int i = 0; i < result.length; i++) {
      if (result[i].id == int.parse(id)) {
        result[i].occurrence++;
        isOccured = true;
      }
    }
    if (!isOccured) {
      result.add(Container(int.parse(id)));
    }
  }
  return result;
}

List<Container> pickBiggest3(List<Container> input) {
  input.sort((a, b) => b.occurrence.compareTo(a.occurrence));
  return input.sublist(0, 3);
}

List<Container> pickSmallest3(List<Container> input) {
  input.sort((a, b) => a.occurrence.compareTo(b.occurrence));
  return input.sublist(0, 3);
}
