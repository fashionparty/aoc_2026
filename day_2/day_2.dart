import '../util/util.dart';

const List<String> pattern = ["r", "o", "y", "g", "b", "v"];

void day2Start() {
  final input = readFull("day_2/input.txt");
  final result1 = measureDistance(input);
  printResult(2, 1, result1);

  final result2 = input.length*6-5;
  printResult(2, 2, result2);
}

int measureDistance(String input) {
  var patternCursor = 0;
  var globalCursor = 0;
  var totalDistance = 0;
  var lastPosition = 0;
  var wayPointCursor = 0;
  var givenWaypoint = input[wayPointCursor];

  while (true) {
    final givenColor = pattern[patternCursor];

    if (givenColor == givenWaypoint && globalCursor != 0) {
      totalDistance += globalCursor - lastPosition;
      lastPosition = globalCursor;
      wayPointCursor++;
      if (wayPointCursor == input.length) {
        break;
      }
      givenWaypoint = input[wayPointCursor];
    }
    if (patternCursor == 5) {
      patternCursor = 0;
    } else {
      patternCursor++;
    }
    globalCursor++;
  }
  return totalDistance;
}