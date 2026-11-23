import 'dart:core';
import 'dart:io';

List<String> readLines(String path) {
  return File(path).readAsLinesSync();
}

String readFull(String path) {
  return File(path).readAsStringSync();
}