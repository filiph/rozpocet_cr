import '../models/budget.dart';

// Source data from assets/budget_2026.tsv
const String _budgetRawTsv = '''
Dávky a podpory	928.539	38.55%	1,293 Kč
Důchody	739.6	30.71%	1,030 Kč
Ostatní dávky sociálního zabezpečení	71.3	2.96%	99 Kč
Nemocenská	47.6	1.98%	66 Kč
Státní sociální podpora a pěstounská péče	43.6	1.81%	61 Kč
Sociální dávky pro vysloužilé vojáky a policisty	15.3	0.64%	21 Kč
Pomoc v hmotné nouzi	7	0.29%	10 Kč
Dávky osobám se zdravotním postižením	4.2	0.17%	6 Kč
			
Politika zaměstnanosti	30.795	1.28%	43 Kč
Podpora v nezaměstnanosti	15.1	0.63%	21 Kč
Zaměstnávání zdravotně postižených občanů	12.4	0.51%	17 Kč
			
Sociální služby	74.315	3.09%	103 Kč
Správa	31.675	1.32%	44 Kč
Služby v oblasti sociální péče	27.766	1.15%	39 Kč
Pomoc manželství a rodinám	4.931	0.20%	7 Kč
Pomoc dětem a mládeži	2.81	0.12%	4 Kč
			
Vzdělávání	273.0	11.33%	380 Kč
Vysokoškolské vzdělávání	55.0	2.28%	77 Kč
			
Obrana	185.2	7.69%	258 Kč
Armáda	144.3	5.99%	201 Kč
Výzkum a vývoj v oblasti obrany	1.3	0.05%	2 Kč
			
Zdravotnictví	173.6	7.21%	242 Kč
			
Sport	10.039	0.42%	14 Kč
			
Bezpečnost	142.8	5.93%	199 Kč
Policie	79.916	3.32%	111 Kč
Soudnictví	20.051	0.83%	28 Kč
Hasiči	13.594	0.56%	19 Kč
Vězeňství	12.8	0.53%	18 Kč
Připravenost na krizové stavy	5.069	0.21%	7 Kč
			
Splácení státního dluhu	110.3	4.58%	154 Kč
			
Doprava	108.6	4.51%	151 Kč
			
Průmysl a obchod	65.6	2.72%	91 Kč
Těžební průmysl a energetika	47.302	1.96%	66 Kč
Výzkum a vývoj v průmyslu	3.831	0.16%	5 Kč
			
Zemědělství	52.8	2.19%	74 Kč
Zemědělská a potravinářská činnost a rozvoj	37.8	1.57%	53 Kč
Správa	6.3	0.26%	9 Kč
Lesní hospodářství	2.3	0.10%	3 Kč
			
Úřady	38.0	1.58%	53 Kč
Národní sportovní agentura	8.3	0.34%	12 Kč
Akademie věd České republiky	8.1	0.34%	11 Kč
Technologická agentura	6.3	0.26%	9 Kč
Český úřad zeměměřický a katastrální	4.5	0.19%	6 Kč
Bezpečnostní informační služba	2.9	0.12%	4 Kč
Digitální a informační agentura	2.1	0.09%	3 Kč
Parlament	1.769	0.07%	2 Kč
Úřad vlády	1.5	0.06%	2 Kč
Český statistický úřad	1.2	0.05%	2 Kč
Senát	0.8	0.03%	1 Kč
Kancelář prezidenta republiky	0.5	0.02%	1 Kč
Ombudsman	0.2	0.01%	0 Kč
			
Bydlení a komunální služby	25.9	1.08%	36 Kč
Rozvoj bydlení	14.4	0.60%	20 Kč
			
Životní prostředí	22.965	0.95%	32 Kč
Ochrana přírody a krajiny	1.756	0.07%	2 Kč
Ochrana ovzduší a klimatu	0.00008	0.00%	0.00011 Kč
			
Kultura	19.6	0.81%	27 Kč
Kultura	10.7	0.44%	15 Kč
Ochrana památek	3.8	0.16%	5 Kč
Církve a náboženské společnosti	3.8	0.16%	5 Kč
			
Mezinárodní pomoc	0.8	0.04%	1 Kč
Dvoustranná spolupráce	0.466533	0.02%	1 Kč
Humanitární pomoc	0.165	0.01%	0.2297 Kč
''';

List<BudgetMinistry> loadBudgetData() {
  final List<BudgetMinistry> ministries = [];
  BudgetMinistry? currentMinistry;

  double parseNum(String s) {
    return double.tryParse(s.replaceAll(',', '')) ?? 0.0;
  }

  double parsePercentage(String s) {
    return double.tryParse(s.replaceAll('%', '').replaceAll(',', '')) ?? 0.0;
  }

  double parseContribution(String s) {
    return double.tryParse(s.replaceAll(' Kč', '').replaceAll(',', '')) ?? 0.0;
  }

  final lines = _budgetRawTsv.trim().split('\n');

  for (var line in lines) {
    if (line.trim().isEmpty) {
      if (currentMinistry != null) {
        ministries.add(currentMinistry);
        currentMinistry = null;
      }
      continue;
    }

    final parts = line.split('\t');
    if (parts.length < 4) continue;

    final name = parts[0];
    final amount = parseNum(parts[1]);
    final percentage = parsePercentage(parts[2]);
    final defaultContribution = parseContribution(parts[3]);

    if (currentMinistry == null) {
      currentMinistry = BudgetMinistry(
        name: name,
        amountBillionCzk: amount,
        percentage: percentage,
        defaultContributionCzk: defaultContribution,
        subItems: [],
      );
    } else {
      currentMinistry.subItems.add(
        BudgetSubItem(
          name: name,
          amountBillionCzk: amount,
          percentage: percentage,
          defaultContributionCzk: defaultContribution,
        ),
      );
    }
  }

  if (currentMinistry != null) {
    ministries.add(currentMinistry);
  }

  for (var m in ministries) {
    m.subItems.sort((a, b) => b.amountBillionCzk.compareTo(a.amountBillionCzk));
  }
  ministries.sort((a, b) => b.amountBillionCzk.compareTo(a.amountBillionCzk));

  return ministries;
}
