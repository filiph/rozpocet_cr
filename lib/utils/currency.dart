final List<int> defaultDenominations = [
  // Avoiding 2000 CZK because it's uncommon.
  1000, 500, 200, 100, 50, 20, 10, 5, 2, 1,
];

/// Takes an [amount] of CZK and returns a map of denomination to count.
/// Uses a greedy algorithm to give the fewest number of coins/notes.
Map<int, int> getDenominationBreakdown(int amount) {
  final Map<int, int> result = {};
  int remaining = amount;

  // We rely on defaultDenominations being sorted from largest to smallest
  for (final denom in defaultDenominations) {
    if (remaining >= denom) {
      int count = remaining ~/ denom;
      result[denom] = count;
      remaining %= denom;
    }
  }

  return result;
}

/// Helper just to get list of single items (e.g. for iteration to show images)
List<int> getDenominationList(int amount) {
  final List<int> result = [];
  final map = getDenominationBreakdown(amount);

  for (final entry in map.entries) {
    final denom = entry.key;
    final count = entry.value;
    for (int i = 0; i < count; i++) {
      result.add(denom);
    }
  }

  return result;
}
