import 'package:aoc_2026/day_1.dart';

import 'common.dart';

Future<void> main(List<String> arguments) async {
  final ids = readFileFromArgs(arguments).map(int.parse).toList();

  final result1 = day1Part1(ids);

  print(result1);

  final result2 = day1Part2(ids);

  print(result2);
}
