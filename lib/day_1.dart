import 'package:collection/collection.dart';

int day1Part1(List<int> ids) {
  final amountById = groupAmountsById(ids);

  final top3 = findTop3(amountById);

  return multiplyIds(top3);
}

int day1Part2(List<int> ids) {
  final amountById = groupAmountsById(ids);

  final bottom3 = findBottom3(amountById);

  return multiplyIds(bottom3);
}

Map<ID, Amount> groupAmountsById(List<int> ids) {
  return ids.groupFoldBy<ID, Amount>(
    ID.new,
    (previous, _) => previous?.addOne() ?? .one,
  );
}

List<(ID, Amount)> sortIDsByAmount(Map<ID, Amount> amountById) {
  return amountById.entries
      .sortedBy((entry) => entry.value)
      .map((entry) => (entry.key, entry.value))
      .toList();
}

List<(ID, Amount)> findTop3(Map<ID, Amount> amountById) {
  return sortIDsByAmount(amountById).reversed.take(3).toList();
}

List<(ID, Amount)> findBottom3(Map<ID, Amount> amountById) {
  return sortIDsByAmount(amountById).take(3).toList();
}

int multiplyIds(List<(ID, Amount)> top3) {
  return top3
      .map((entry) => entry.$1)
      .fold(1, (previousValue, element) => previousValue * element.value);
}

extension type const ID(final int value) implements Object;

extension type const Amount(final int value) implements int {
  static const one = Amount(1);

  Amount addOne() => Amount(value + 1);
}
