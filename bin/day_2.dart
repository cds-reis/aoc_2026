import 'package:aoc_2026/day_2.dart';

import 'common.dart';

void main(List<String> args) {
  final input = readFileFromArgs(args).first;

  final result1 = day2Part1(input);

  print(result1);

  final result2 = day2Part2(input);

  print(result2);
}
