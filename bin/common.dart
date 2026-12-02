import 'dart:io';

Future<List<String>> readFile(String inputFile) async {
  try {
    final lines = await File(inputFile).readAsLines();

    return lines
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  } on Exception catch (e) {
    throw Exception('Error reading file $inputFile: $e');
  }
}
