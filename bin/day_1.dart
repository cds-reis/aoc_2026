import 'package:aoc_2026/day_1.dart';
import 'package:collection/collection.dart';

import 'common.dart';

Future<void> main(List<String> arguments) async {
  final fileInput = arguments.firstOrNull;

  if (fileInput == null) {
    print('Please provide the input file path as an argument.');
    return;
  }

  final ids = (await readFile(fileInput)).map(int.parse).toList();

  final result1 = day1Part1(ids);

  print(result1);

  final result2 = day1Part2(ids);

  print(result2);
}
