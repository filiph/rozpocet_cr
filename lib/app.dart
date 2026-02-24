import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'components/markdown_content.dart';
import 'components/ministry_card.dart';
import 'components/ministry_comparison_table.dart';
import 'data/budget_data.dart';
import 'models/budget.dart';

class PresetLink extends StatelessComponent {
  final String label;
  final String amountStr;
  final ValueChanged<String> onSelected;

  const PresetLink({
    required this.label,
    required this.amountStr,
    required this.onSelected,
  });

  @override
  Component build(BuildContext context) {
    return li([
      Component.text('$label: '),
      a(
        href: '#',
        events: {
          'click': (e) {
            e.preventDefault();
            onSelected(amountStr);
          },
        },
        [Component.text('$amountStr Kč')],
      ),
    ]);
  }
}

@client
class App extends StatefulComponent {
  const App({super.key});

  @override
  State<App> createState() => AppState();
}

class AppState extends State<App> {
  int weeklyTaxes = 3354;
  late List<BudgetMinistry> ministries;

  // Controller to handle direct input string before parsing
  String inputText = "3354";
  bool showTaxInputError = false;

  // Custom Item Tracker State
  String customItemName = "Vlastní položka";
  String customItemValueStr = "0";

  double get totalBudgetBillionCzk {
    return ministries.fold(0.0, (sum, min) => sum + min.amountBillionCzk);
  }

  @override
  void initState() {
    super.initState();
    ministries = loadBudgetData();
  }

  void onTaxChanged(String value) {
    setState(() {
      inputText = value;
      final parsed = int.tryParse(value);
      if (parsed == null || parsed < 0) {
        showTaxInputError = true;
      } else {
        showTaxInputError = false;
        weeklyTaxes = parsed;
      }
    });
  }

  void onCustomItemNameChanged(String value) {
    setState(() {
      customItemName = value.trim().isEmpty ? "Vlastní položka" : value.trim();
    });
  }

  void onCustomItemValueChanged(String value) {
    setState(() {
      customItemValueStr = value;
    });
  }

  @override
  Component build(BuildContext context) {
    final customValue =
        double.tryParse(customItemValueStr.replaceAll(',', '.')) ?? 0.0;

    final percentage = totalBudgetBillionCzk > 0
        ? (customValue / totalBudgetBillionCzk) * 100
        : 0.0;
    final customMinistry = BudgetMinistry(
      name: customItemName,
      amountBillionCzk: customValue,
      percentage: percentage,
      defaultContributionCzk: 0,
    );

    return div(classes: 'app-container', [
      header(classes: 'app-header', [
        MarkdownHeader(),

        ul(classes: 'preset-links', [
          PresetLink(
            label:
                'Dítě, které dostává 100 Kč týdně kapesné (státu dá jenom 21% DPH)',
            amountStr: '21',
            onSelected: onTaxChanged,
          ),
          PresetLink(
            label: 'Průměrný občan ČR (výpočet viz dole)',
            amountStr: '3354',
            onSelected: onTaxChanged,
          ),
          PresetLink(
            label: 'Průměrný výdělečně činný občan ČR (výpočet viz dole)',
            amountStr: '6269',
            onSelected: onTaxChanged,
          ),
        ]),

        div(classes: 'input-group', [
          label(htmlFor: 'tax-input', [Component.text('Dáváte státu týdně: ')]),
          div(classes: 'input-row', [
            input(
              id: 'tax-input',
              type: InputType.text,
              value: inputText,
              onInput: (value) => onTaxChanged(value.toString()),
              attributes: {'inputmode': 'numeric'},
            ),
            span(classes: 'currency-label', [Component.text(' Kč')]),
          ]),
        ]),
        if (showTaxInputError)
          div(classes: 'error-message', [
            Component.text('Zadejte prosím platné celé číslo.'),
          ]),
      ]),
      main_(classes: 'card-list', [
        ...ministries.map(
          (m) => MinistryCard(
            ministry: m,
            weeklyTaxBase: weeklyTaxes.toDouble(),
            totalBudgetBillionCzk: totalBudgetBillionCzk,
          ),
        ),
      ]),

      MinistryComparisonTable(ministries: ministries),

      // Custom item builder
      div(classes: 'custom-item-builder card', [
        h3([Component.text('Vytvořit vlastní položku')]),
        p([
          Component.text(
            'Tahle karta je tady pro případy, kdy si chcete udělat obrázek o něčem, co není vypsáno výše. '
            'Pokud se například dozvíte, že se plánuje nový výdaj vlády, který bude stát dvě a půl miliardy Kč, můžete níže vepsat 2.5. '
            'Jenom nezapomínejte, že se tady bavíme o ročním rozpočtu - takže jestli vláda chce tento rok investovat do něčeho, z čeho bude Česko těžit dalších 10 let, tak tu částku vydělte deseti.',
          ),
        ]),
        p([
          Component.text(
            'Existuje i zjednodušený výpočet, který zvládnete i z hlavy. Vemte si částku v miliardách Kč, a vynásobte ji 1,5x. Vyjde vám počet korun, které průměrný Čech za výdaj zaplatí každý týden. Takže třeba něco za 4 miliardy vyjde na 6 Kč týdně.',
          ),
        ]),
        div(classes: 'input-group', [
          label(htmlFor: 'custom-name', [Component.text('Název: ')]),
          input(
            id: 'custom-name',
            type: InputType.text,
            value: customItemName == "Vlastní položka" ? "" : customItemName,
            onInput: (val) => onCustomItemNameChanged(val.toString()),
            attributes: {'placeholder': 'Vlastní položka'},
          ),
        ]),
        div(classes: 'input-group', [
          label(htmlFor: 'custom-value', [
            Component.text('Částka (mld. Kč): '),
          ]),
          input(
            id: 'custom-value',
            type: InputType
                .text, // Text type allows invalid characters to stay visible
            value: customItemValueStr == "0" ? "" : customItemValueStr,
            onInput: (val) => onCustomItemValueChanged(val.toString()),
            attributes: {
              'placeholder': '0.00',
              'inputmode': 'decimal',
            }, // Hint for mobile keyboards
          ),
        ]),
        if (double.tryParse(customItemValueStr.replaceAll(',', '.')) == null &&
            customItemValueStr.isNotEmpty &&
            customItemValueStr != "0")
          div(classes: 'error-message', [
            Component.text('Zadejte prosím platné číslo.'),
          ]),
      ]),

      // Render custom item card below builder
      MinistryCard(
        ministry: customMinistry,
        weeklyTaxBase: weeklyTaxes.toDouble(),
        totalBudgetBillionCzk: totalBudgetBillionCzk,
      ),
      MarkdownFooter(),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('body').styles(
      raw: {
        'margin': '0',
        'margin-bottom': '10em',
        'padding': '0',
        'font-family': 'Inter, system-ui, sans-serif',
        'background-color': '#F8FAFC',
        'color': '#0F172A',
      },
    ),
    css('.app-container').styles(
      raw: {'max-width': '800px', 'margin': '0 auto', 'padding': '24px'},
    ),
    css('.app-header').styles(
      raw: {'text-align': 'left', 'margin-bottom': '48px', 'padding': '32px 0'},
    ),
    css('.app-header h1').styles(
      raw: {
        'text-align': 'left',
        'font-size': '2.5em',
        'font-weight': '800',
        'margin': '0 0 16px 0',
        'color': '#1E293B',
        'letter-spacing': '-1px',
      },
    ),
    css('.app-header p').styles(
      raw: {
        'text-align': 'left',
        'margin-bottom': '32px',
        'line-height': '1.5em',
      },
    ),
    css('.highlight').styles(raw: {'background-color': 'yellow'}),
    css('.signature').styles(raw: {'text-align': 'right'}),
    css('.app-header ol').styles(
      raw: {
        'text-align': 'left',
        'margin-bottom': '32px',
        'padding-left': '24px',
      },
    ),
    css('.app-header ol li').styles(raw: {'margin-bottom': '8px'}),
    css('.input-group').styles(
      raw: {
        'display': 'flex',
        'flex-direction': 'column',
        'align-items': 'flex-start',
        'gap': '12px',
      },
    ),
    css('.input-group label').styles(
      raw: {'font-size': '16px', 'font-weight': '600', 'color': '#334155'},
    ),
    css('.input-group input').styles(
      raw: {
        'font-size': '20px',
        'padding': '10px 16px',
        'border-radius': '12px',
        'border': '2px solid #CBD5E1',
        'width': '100%',
        'max-width': '180px',
        'box-sizing': 'border-box',
        'text-align': 'left',
        'font-weight': '700',
        'color': '#0F172A',
        'box-shadow': '0 4px 6px rgba(0,0,0,0.04)',
        'transition': 'border-color 0.2s ease-in-out',
        'outline': 'none',
      },
    ),
    css('#custom-name').styles(raw: {'max-width': '250px'}),
    css('.input-group input:focus').styles(raw: {'border-color': '#3B82F6'}),
    css('.input-row').styles(
      raw: {
        'display': 'flex',
        'flex-direction': 'row',
        'align-items': 'center',
      },
    ),
    css('.currency-label').styles(
      raw: {
        'font-size': '24px',
        'font-weight': '700',
        'color': '#0F172A',
        'margin-left': '12px',
      },
    ),
    css('.preset-links').styles(
      raw: {
        'text-align': 'left',
        'padding-left': '40px',
        'margin': '0 0 32px 0',
      },
    ),
    css('.preset-links li').styles(raw: {'margin-bottom': '8px'}),
    css('.preset-links li a').styles(
      raw: {
        'color': '#3B82F6',
        'text-decoration': 'none',
        'font-weight': '500',
        'transition': 'color 0.2s',
      },
    ),
    css(
      '.preset-links li a:hover',
    ).styles(raw: {'color': '#2563EB', 'text-decoration': 'underline'}),
    css('.error-message').styles(
      raw: {'color': '#EF4444', 'font-weight': '600', 'margin-top': '8px'},
    ),
    css('.custom-item-builder').styles(
      raw: {
        'background-color': '#ffffff',
        'border-radius': '16px',
        'padding': '32px',
        'margin-top': '48px',
        'box-shadow': '0 8px 24px rgba(0,0,0,0.06)',
        'border': '1px solid #F0F0F0',
        'display': 'flex',
        'flex-direction': 'column',
        'gap': '16px',
      },
    ),
    css('.custom-item-builder h3').styles(
      raw: {
        'margin': '0 0 8px 0',
        'font-size': '22px',
        'font-weight': '700',
        'color': '#0F172A',
      },
    ),
    css(
      '.custom-item-builder .input-group',
    ).styles(raw: {'align-items': 'flex-start', 'gap': '8px'}),
    css('.custom-item-builder .input-group input').styles(
      raw: {'width': '100%', 'max-width': '250px', 'text-align': 'left'},
    ),
    css('.card-list').styles(
      raw: {'display': 'flex', 'flex-direction': 'column', 'gap': '24px'},
    ),
    css('.markdown-footer').styles(
      raw: {
        'margin-top': '48px',
        'padding-top': '24px',
        'border-top': '1px solid #E2E8F0',
        'color': '#64748B',
        'line-height': '1.6em',
      },
    ),
    css(
      '.markdown-footer h3',
    ).styles(raw: {'color': '#475569', 'margin-bottom': '16px'}),
    css(
      '.markdown-footer ul',
    ).styles(raw: {'padding-left': '20px', 'margin-bottom': '8px'}),
    css('.markdown-footer li').styles(raw: {'margin-bottom': '4px'}),
    css(
      '.markdown-footer a',
    ).styles(raw: {'color': '#3B82F6', 'text-decoration': 'none'}),
    css(
      '.markdown-footer a:hover',
    ).styles(raw: {'text-decoration': 'underline'}),

    // Mobile responsive adjustments
    css(':root').styles(raw: {'--money-scale': '1'}),
    css.media(MediaQuery.screen(maxWidth: 600.px), [
      css(':root').styles(raw: {'--money-scale': '0.5'}),
      css(
        '.ministry-stats',
      ).styles(raw: {'align-items': 'flex-start !important'}),
    ]),

    // Import Inter font
    css.import(
      'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap',
    ),
  ];
}
