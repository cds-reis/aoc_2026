import 'dart:io';

List<String> readFileFromArgs(List<String> arguments) {
  final inputFile = arguments.firstOrNull;

  if (inputFile == null) {
    throw Exception('Please provide the input file path as an argument.');
  }

  return readFile(inputFile);
}

List<String> readFile(String inputFile) {
  try {
    final lines = File(inputFile).readAsLinesSync();

    return lines
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  } on Exception catch (e) {
    throw Exception('Error reading file $inputFile: $e');
  }
}
