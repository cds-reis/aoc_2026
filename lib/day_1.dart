import 'package:collection/collection.dart';

int day1Part1(List<int> ids) {
  final amountById = groupAmountsById(ids);

  final top3 = findTop3(amountById);

  return multiplyTop3Ids(top3);
}

int multiplyTop3Ids(List<(ID, Amount)> top3) {
  return top3
      .map((entry) => entry.$1)
      .fold(1, (previousValue, element) => previousValue * element.value);
}

List<(ID, Amount)> findTop3(Map<ID, Amount> amountById) {
  return sortIDsByAmount(amountById).reversed.take(3).toList();
}

List<(ID, Amount)> sortIDsByAmount(Map<ID, Amount> amountById) {
  return amountById.entries
      .sortedBy((entry) => entry.value)
      .map((entry) => (entry.key, entry.value))
      .toList();
}

Map<ID, Amount> groupAmountsById(List<int> ids) {
  return ids.groupFoldBy<ID, Amount>(
    ID.new,
    (previous, _) => previous?.addOne() ?? .one,
  );
}

extension type const ID(final int value) implements Object;

extension type const Amount(final int value) implements int {
  static const one = Amount(1);

  Amount addOne() => Amount(value + 1);
}
