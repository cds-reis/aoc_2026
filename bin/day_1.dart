import 'dart:io';

import 'package:aoc_2026/day_1.dart';
import 'package:collection/collection.dart';

Future<void> main(List<String> arguments) async {
  final fileInput = arguments.firstOrNull;

  if (fileInput == null) {
    print('Please provide the input file path as an argument.');
    return;
  }

  final ids = await readFile(fileInput);

  final result1 = day1Part1(ids);

  print(result1);

  final result2 = day1Part2(ids);

  print(result2);
}

Future<List<int>> readFile(String inputFile) async {
  try {
    final lines = await File(inputFile).readAsLines();

    return lines
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .map(int.parse)
        .toList();
  } on Exception catch (e) {
    throw Exception('Error reading file $inputFile: $e');
  }
}
