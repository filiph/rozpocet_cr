import '../models/budget.dart';

// Source data from assets/czech_republic_budget.tsv
const String _budgetRawTsv = '''
Ministerstvo práce a sociálních věcí	968.7545	41.63%	1,404 Kč
Důchody	717.2	30.82%	1,039 Kč
Dávky státní sociální podpory a pěstounské péče	61.2	2.63%	89 Kč
Dávky nemocenského pojištění	47.6	2.05%	69 Kč
Příspěvek na péči	45.0	1.93%	65 Kč
Dávky pomoci v hmotné nouzi	14.9	0.64%	22 Kč
Zvláštní dávky ozbrojených sborů	14.8	0.64%	21 Kč
Podpory v nezaměstnanosti	12.0	0.52%	17 Kč
Dávky osobám se zdravotním postižením	4.0	0.17%	6 Kč

Ministerstvo školství, mládeže a tělovýchovy	290.878	12.50%	422 Kč
Výdaje regionálního školství a přímo řízených organizací	0.0	0.00%	0 Kč
Věda a vysoké školy	0.0	#DIV/0!	#DIV/0!

Ministerstvo dopravy	139.5	5.99%	202 Kč
Dotace pro státní fond dopravy a infrastruktury	0.0	0.00%	0 Kč
Drážní a kombinovaná doprava	0.0	0.00%	0 Kč

Ministerstvo vnitra	107.766	4.63%	156 Kč
Policie	0.0	0.00%	0 Kč
Hasiči	0.0	0.00%	0 Kč
Výdaje a zabezpečení plnění úkolů MV	0.0	0.00%	0 Kč
Dávky důchodového pojištění	0.0	0.00%	0 Kč

Ministerstvo obrany	154.395	6.63%	224 Kč
Armáda ČR	0.0	0.00%	0 Kč
Vytváření a rozvoj systému obrany státu	0.0	0.00%	0 Kč
Zajištění dávek důchodového pojištění	0.0	0.00%	0 Kč
Zajištění strategického zpravodajství	0.0	0.00%	0 Kč
Zajištění dávek výsluhových náležitostí	0.0	0.00%	0 Kč

Ministerstvo zemědělství	59.024	2.54%	86 Kč
Podpora agrárního sektoru	0.0	0.00%	0 Kč
Podpora lesního hospodářství	0.0	0.00%	0 Kč
Podpora vodního hospodářství	0.0	0.00%	0 Kč

Ministerstvo průmyslu a obchodu	35.804	1.54%	52 Kč
Podpora podnikání	0.0	0.00%	0 Kč
Dotace na obnovitelné zdroje energie	0.0	0.00%	0 Kč
Zahlazování následků hornické činnosti	0.0	0.00%	0 Kč
Financování Správy úložišť radioaktivních odpadů	0.0	0.00%	0 Kč

Ministerstvo spravedlnosti	39.411	1.69%	57 Kč
Justiční část	0.0	0.00%	0 Kč
Vězeňská část	0.0	0.00%	0 Kč

Ministerstvo pro místní rozvoj	13.303	0.57%	19 Kč
Regionální rozvoj a cestovní ruch	0.0	0.00%	0 Kč
Dotace Státnímu fondu podpory investic	0.0	0.00%	0 Kč
Horská služba	0.0	0.00%	0.0 Kč

Ministerstvo životního prostředí	21.336	0.92%	31 Kč
Dotace SFŽP	0.0	0.00%	0 Kč
Ochrana klimatu a ovzduší	0.0	0.00%	0 Kč
Ochrana přírody a krajiny	0.0	0.00%	0 Kč

Ministerstvo financí	24.935	1.07%	36 Kč
Zabezpečení úkolů finanční správy	0.0	0.00%	0 Kč
Zabezpečení úkolů celní správy	0.0	0.00%	0 Kč

Ministerstvo zdravotnictví	17.633	0.76%	26 Kč
Zdravotnické programy	0.0	0.00%	0 Kč
Zvláštní zdravotnická zařízení a služby pro zdravotnictví	0.0	0.00%	0 Kč
Výzkum a vývoj ve zdravotnictví	0.0	0.00%	0 Kč
Lůžková péče	0.0	0.00%	0 Kč

Ministerstvo kultury	21.522	0.92%	31 Kč
Příspěvková organizace	0.0	0.00%	0 Kč
Majetkové vyrovnání s církvemi	0.0	0.00%	0 Kč
Státní fond kinematografie	0.0	0.00%	0 Kč

Ministerstvo zahraničních věcí	9.902	0.43%	14 Kč
Příspěvky neziskovým organizacím a dary institucím do zahraničí	0.0	0.00%	0 Kč

Všeobecná pokladní správa	269.019	11.56%	390 Kč
Odvody do rozpočtu EU	0.0	0.00%	0 Kč
Stavební spoření	0.0	0.00%	0 Kč

Státní dluh	99.967	4.30%	145 Kč
Obsluha státního dluhu	100.0	4.30%	145 Kč

Ostatní úřady	37.77	1.62%	55 Kč
Úřad vlády	1.5	0.06%	2.2 Kč
Poslanecká sněmovna	1.7	0.07%	2.5 Kč
Senát	0.7	0.03%	1.0 Kč
Kancelář prezidenta republiky	0.5	0.02%	0.7 Kč
Akademie věd	8.0	0.34%	11.5 Kč
Technologická agentura ČR	6.7	0.29%	9.6 Kč
Grantová agentura	4.8	0.21%	7.0 Kč
Národní sportovní agentura	7.9	0.34%	11.5 Kč
Český úřad zeměměřický a katastrální	4.3	0.18%	6.2 Kč
Správa státních hmotných rezerv	4.1	0.17%	5.9 Kč
Bezpečnostní informační služba (BIS)	2.4	0.10%	3.4 Kč
Český statistický úřad	1.4	0.06%	2.0 Kč
Nejvyšší kontrolní úřad (NKÚ)	0.6	0.03%	0.9 Kč
Český telekomunikační úřad	2.2	0.09%	3.2 Kč
Národní úřad pro kybernetickou a informační bezpečnost	0.7	0.03%	1.0 Kč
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

  return ministries;
}
