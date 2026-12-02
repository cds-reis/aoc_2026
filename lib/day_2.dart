const waypoints = ['r', 'o', 'y', 'g', 'b', 'v'];
int indexOfWaypoint(String waypoint) => waypoints.indexOf(waypoint);
final longestPossibleDistance = waypoints.length;

int day2Part1(String input) {
  int currentIndex = 0;
  int totalDistance = 0;

  for (final waypoint in input.split('')) {
    final nextIndex = indexOfWaypoint(waypoint);
    final distance = calculateDistance(currentIndex, nextIndex);
    totalDistance += distance;
    currentIndex = nextIndex;
  }

  return totalDistance;
}

int day2Part2(String input) {
  final steps = ['r'];

  final waypoints = input.split('');

  while (waypoints.isNotEmpty) {
    int? indexWithLongestDistance;
    int? longestDistance;

    for (int i = 0; i < waypoints.length; i++) {
      final currentWaypoint = steps.last;
      final nextWaypoint = waypoints[i];
      final distance = calculateDistanceBetweenWaypoints(
        currentWaypoint,
        nextWaypoint,
      );

      if (distance == longestPossibleDistance) {
        indexWithLongestDistance = i;
        longestDistance = distance;
        break;
      }

      if (longestDistance == null || distance > longestDistance) {
        longestDistance = distance;
        indexWithLongestDistance = i;
      }
    }

    if (indexWithLongestDistance != null) {
      final (nextWaypoint) = waypoints.removeAt(indexWithLongestDistance);
      steps.add(nextWaypoint);
      indexWithLongestDistance = null;
      longestDistance = null;
    }

    print('Steps: ${steps.join('')}');
  }

  steps.removeAt(0);

  print('Steps: ${steps.join('')}');

  return day2Part1(steps.join());
}

int calculateDistanceBetweenWaypoints(String a, String b) {
  final indexA = indexOfWaypoint(a);
  final indexB = indexOfWaypoint(b);

  return calculateDistance(indexA, indexB);
}

int calculateDistance(int currentIndex, int nextIndex) {
  if (currentIndex == nextIndex) return waypoints.length;

  int distance = 0;

  while (currentIndex != nextIndex) {
    currentIndex = (currentIndex + 1) % waypoints.length;
    distance++;
  }

  return distance;
}
