import '../models/budget.dart';

// Source data from assets/czech_republic_budget.tsv
const String _budgetRawTsv = '''
Ministerstvo práce a sociálních věcí	757.99	40.04%	1,350 Kč
Důchody	544.96	28.78%	971 Kč
Dávky státní sociální podpory a pěstounské péče	59.05	3.12%	105 Kč
Dávky nemocenského pojištění	44.6	2.36%	79 Kč
Příspěvek na péči	35.62	1.88%	63 Kč
Dávky pomoci v hmotné nouzi	5.62	0.30%	10 Kč
Podpory v nezaměstnanosti	8.06	0.43%	14 Kč
Podpora zaměstnání osob se zdravotním postižením	9.2	0.49%	16 Kč
Dávky osobám se zdravotním postižením	3	0.16%	5 Kč

Ministerstvo školství, mládeže a tělovýchovy	249.56	13.18%	444 Kč
Výdaje regionálního školství a přímo řízených organizací	187.87	9.92%	335 Kč
Věda a vysoké školy	48.37	2.55%	86 Kč

Ministerstvo dopravy	107.23	5.66%	191 Kč
Dotace pro státní fond dopravy a infrastruktury	89.84	4.75%	160 Kč
Drážní a kombinovaná doprava	12.89	0.68%	23 Kč

Ministerstvo vnitra	90.75	4.79%	162 Kč
Policie	48.88	2.58%	87 Kč
Hasiči	13.08	0.69%	23 Kč
Výdaje a zabezpečení plnění úkolů MV	14.92	0.79%	27 Kč
Dávky důchodového pojištění	7.4	0.39%	13 Kč

Ministerstvo obrany	88.14	4.66%	157 Kč
Armáda ČR	61.66	3.26%	110 Kč
Vytváření a rozvoj systému obrany státu	12.55	0.66%	22 Kč
Zajištění dávek důchodového pojištění	5.14	0.27%	9 Kč
Zajištění strategického zpravodajství	4.22	0.22%	8 Kč
Zajištění dávek výsluhových náležitostí	3.04	0.16%	5 Kč

Ministerstvo zemědělství	58.63	3.10%	104 Kč
Podpora agrárního sektoru	41.64	2.20%	74 Kč
Podpora lesního hospodářství	3.58	0.19%	6 Kč
Podpora vodního hospodářství	2.31	0.12%	4 Kč

Ministerstvo průmyslu a obchodu	56.73	3.00%	101 Kč
Podpora podnikání	32.41	1.71%	58 Kč
Dotace na obnovitelné zdroje energie	19	1.00%	34 Kč
Zahlazování následků hornické činnosti	2.41	0.13%	4 Kč
Financování Správy úložišť radioaktivních odpadů	0.59	0.03%	1 Kč

Ministerstvo spravedlnosti	31.98	1.69%	57 Kč
Justiční část	19.78	1.04%	35 Kč
Vězeňská část	12.21	0.64%	22 Kč

Ministerstvo pro místní rozvoj	28.58	1.51%	51 Kč
Regionální rozvoj a cestovní ruch	26.16	1.38%	47 Kč
Dotace Státnímu fondu podpory investic	0.91	0.05%	2 Kč
Horská služba	0.25	0.01%	0.4 Kč

Ministerstvo životního prostředí	22.7	1.20%	40 Kč
Dotace SFŽP	9.66	0.51%	17 Kč
Ochrana klimatu a ovzduší	3.53	0.19%	6 Kč
Ochrana přírody a krajiny	1.94	0.10%	3 Kč

Ministerstvo financí	21.95	1.16%	39 Kč
Zabezpečení úkolů finanční správy	12.35	0.65%	22 Kč
Zabezpečení úkolů celní správy	5.92	0.31%	11 Kč

Ministerstvo zdravotnictví	17.98	0.95%	32 Kč
Zdravotnické programy	8.11	0.43%	14 Kč
Zvláštní zdravotnická zařízení a služby pro zdravotnictví	4.68	0.25%	8 Kč
Výzkum a vývoj ve zdravotnictví	1.83	0.10%	3 Kč
Lůžková péče	0.32	0.02%	1 Kč

Ministerstvo kultury	15.22	0.80%	27 Kč
Příspěvková organizace	7.72	0.41%	14 Kč
Majetkové vyrovnání s církvemi	3.25	0.17%	6 Kč
Státní fond kinematografie	0.8	0.04%	1 Kč

Ministerstvo zahraničních věcí	8.28	0.44%	15 Kč
Příspěvky neziskovým organizacím a dary institucím do zahraničí	1.51	0.08%	3 Kč

Všeobecná pokladní správa	227.75	12.03%	406 Kč
Odvody do rozpočtu EU	60	3.17%	107 Kč
Stavební spoření	4.3	0.23%	8 Kč

Státní dluh	49.97	2.64%	89 Kč
Obsluha státního dluhu	49.97	2.64%	89 Kč

Operace státních finančních aktiv	19.16	1.01%	34 Kč

Ostatní úřady	30.48	1.61%	54.3 Kč
Úřad vlády	1.51	0.08%	2.7 Kč
Poslanecká sněmovna	1.5	0.08%	2.7 Kč
Senát	0.65	0.03%	1.2 Kč
Kancelář prezidenta republiky	0.42	0.02%	0.7 Kč
Akademie věd	7	0.37%	12.5 Kč
Technologická agentura ČR	5.66	0.30%	10.1 Kč
Grantová agentura	4.67	0.25%	8.3 Kč
Národní sportovní agentura	4.6	0.24%	8.2 Kč
Český úřad zeměměřický a katastrální	3.62	0.19%	6.4 Kč
Správa státních hmotných rezerv	2.54	0.13%	4.5 Kč
Bezpečnostní informační služba (BIS)	2.12	0.11%	3.8 Kč
Česká statistický úřad	1.25	0.07%	2.2 Kč
Nejvyšší kontrolní úřad (NKÚ)	0.81	0.04%	1.4 Kč
Český telekomunikační úřad	0.73	0.04%	1.3 Kč
Národní úřad pro kybernetickou a informační bezpečnost	0.53	0.03%	0.9 Kč
Ombudsman	0.16	0.01%	0.3 Kč

Ukrajina	1.5	0.08%	2.7 Kč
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
