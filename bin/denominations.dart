import 'dart:math';

void main() {
  // --- CONFIGURATION ---

  // List of amounts to process
  final List<int> amounts = [
    1351, 971, // 105, 79, 63, 10, 14, 16, 5,
    445, //335, 86,
    191, //160, 23,
    162, //87, 23, 27, 13,
    157, //110, 22, 9, 8, 5,
    104, //74, 6, 4,
    101, //58, 34, 4, 1,
    57, //35, 22,
    51, //47, 2, 0,
    40, //17, 6, 3,
    39, //22, 11,
    32, //14, 8, 3, 1,
    27, //14, 6, 1,
    15, //3,
    406, //107, 8,
    89, //89,
    34,
    12, // akademie ved
    4, // BIS
    3, // Ukrajina
    13, // F-35
    5, // F-35 vs Gripen
  ];

  // Available denominations (CZK example)
  final List<int> denominations = [
    1,
    2,
    5,
    10,
    20,
    50,
    100,
    200,
    500,
    1000,
    2000,
  ];

  // --- ALGORITHM ---

  // Ensure denominations are sorted from largest to smallest for greedy algorithm
  denominations.sort((a, b) => b.compareTo(a));

  // 1. Store the maximum count needed for each denomination across all amounts (Reusable)
  final Map<int, int> globalMaxRequirements = {};

  // 2. Store the total count needed if showing all amounts at once (Cumulative)
  final Map<int, int> globalTotalRequirements = {};

  print('--- Individual Breakdowns ---');

  for (var amount in amounts) {
    int remaining = amount;
    List<int> breakdownList = [];

    // Greedy decomposition
    for (var denom in denominations) {
      if (remaining >= denom) {
        int count = remaining ~/ denom; // Integer division
        remaining %= denom; // Remainder

        // Add to list for display
        for (int i = 0; i < count; i++) {
          breakdownList.add(denom);
        }

        // Update Reusable (Max) Logic
        int currentMax = globalMaxRequirements[denom] ?? 0;
        globalMaxRequirements[denom] = max(currentMax, count);

        // Update Cumulative (Total) Logic
        int currentTotal = globalTotalRequirements[denom] ?? 0;
        globalTotalRequirements[denom] = currentTotal + count;
      }
    }

    // Output 1: Simplest way to put this amount together
    print('$amount = ${breakdownList.join(' + ')}');
  }

  // Helper to print maps sorted by denomination
  void printRequirements(Map<int, int> requirements) {
    final sortedKeys = requirements.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    for (var denom in sortedKeys) {
      print('${requirements[denom]}x $denom');
    }
  }

  // Output 2: Denominations needed if reusing items (Max of any single amount)
  print('\n--- Reusable Set (Max needed for any single amount) ---');
  printRequirements(globalMaxRequirements);

  // Output 3: Denominations needed for everything at once (Sum of all amounts)
  print('\n--- Total Set (Sum of all amounts) ---');
  printRequirements(globalTotalRequirements);
}
