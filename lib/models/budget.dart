class BudgetSubItem {
  final String name;
  final double amountBillionCzk;
  final double percentage;
  final double defaultContributionCzk;

  const BudgetSubItem({
    required this.name,
    required this.amountBillionCzk,
    required this.percentage,
    required this.defaultContributionCzk,
  });
}

class BudgetMinistry {
  final String name;
  final double amountBillionCzk;
  final double percentage;
  final double defaultContributionCzk;
  final List<BudgetSubItem> subItems;

  const BudgetMinistry({
    required this.name,
    required this.amountBillionCzk,
    required this.percentage,
    required this.defaultContributionCzk,
    this.subItems = const [],
  });

  BudgetMinistry copyWith({
    String? name,
    double? amountBillionCzk,
    double? percentage,
    double? defaultContributionCzk,
    List<BudgetSubItem>? subItems,
  }) {
    return BudgetMinistry(
      name: name ?? this.name,
      amountBillionCzk: amountBillionCzk ?? this.amountBillionCzk,
      percentage: percentage ?? this.percentage,
      defaultContributionCzk:
          defaultContributionCzk ?? this.defaultContributionCzk,
      subItems: subItems ?? this.subItems,
    );
  }
}
