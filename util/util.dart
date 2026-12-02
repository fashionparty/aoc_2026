import 'dart:core';
import 'dart:io';

List<String> readLines(String path) {
  return File(path).readAsLinesSync();
}

String readFull(String path) {
  return readLines(path).join();
}

void printResult(int day, puzzle, answer) {
  print("==========");
  print("DAY: $day");
  print("PUZZLE: $puzzle");
  print("ANSWER: $answer");
}
