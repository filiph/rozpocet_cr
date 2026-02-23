import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';
import '../models/budget.dart';
import '../utils/format.dart';
import 'money_display.dart';

class MinistryCard extends StatelessComponent {
  final BudgetMinistry ministry;
  final double weeklyTaxBase; // e.g. 3372
  final double totalBudgetBillionCzk;

  const MinistryCard({
    required this.ministry,
    required this.weeklyTaxBase,
    required this.totalBudgetBillionCzk,
  });

  @override
  Component build(BuildContext context) {
    final userContribution =
        (weeklyTaxBase * (ministry.amountBillionCzk / totalBudgetBillionCzk));

    return div(classes: 'ministry-card', [
      div(classes: 'ministry-header', [
        h2([Component.text(ministry.name)]),
        div(classes: 'ministry-stats', [
          span(classes: 'amount', [
            Component.text('${formatAmountCzk(userContribution)} Kč / týden'),
          ]),
          span(classes: 'total', [
            Component.text(
              '${formatAmountCzk(ministry.amountBillionCzk)} mld. Kč ročně',
            ),
          ]),
        ]),
      ]),

      div(classes: 'progress-bar-container', [
        div(
          classes: 'progress-bar-fill',
          styles: Styles(
            raw: {'width': '${ministry.percentage.toStringAsFixed(2)}%'},
          ),
          [],
        ),
      ]),

      div(classes: 'percentage-label', [
        Component.text('${formatAmountCzk(ministry.percentage)} % z rozpočtu'),
      ]),

      MoneyDisplay(amountCzk: userContribution),

      if (ministry.subItems.isNotEmpty)
        div(classes: 'subitems', [
          ...ministry.subItems.map((sub) {
            final subContribution =
                (weeklyTaxBase *
                (sub.amountBillionCzk / totalBudgetBillionCzk));
            return div(
              classes: 'subitem-row',
              attributes: {
                'title':
                    '${formatAmountCzk(sub.amountBillionCzk)} mld. Kč ročně',
              },
              [
                div(classes: 'subitem-info', [
                  div(classes: 'subitem-name', [Component.text(sub.name)]),
                  div(classes: 'subitem-amount', [
                    Component.text('${formatAmountCzk(subContribution)} Kč'),
                  ]),
                ]),
                MoneyDisplay(amountCzk: subContribution, compact: true),
              ],
            );
          }),
        ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.ministry-card').styles(
      raw: {
        'background-color': '#ffffff',
        'border-radius': '16px',
        'padding': '24px',
        'margin-bottom': '24px',
        'box-shadow': '0 8px 24px rgba(0,0,0,0.06)',
        'border': '1px solid #F0F0F0',
      },
    ),
    css('.ministry-header').styles(
      raw: {
        'display': 'flex',
        'justify-content': 'space-between',
        'align-items': 'flex-start',
        'flex-wrap': 'wrap',
        'gap': '16px',
      },
    ),
    css('.ministry-header h2').styles(
      raw: {
        'margin': '0',
        'font-size': '24px',
        'font-weight': '700',
        'color': '#1E293B',
        'flex': '1 1 200px',
      },
    ),
    css('.ministry-stats').styles(
      raw: {
        'display': 'flex',
        'flex-direction': 'column',
        'align-items': 'flex-end',
      },
    ),
    css('.ministry-stats .amount').styles(
      raw: {'font-size': '20px', 'font-weight': '700', 'color': '#0F172A'},
    ),
    css('.ministry-stats .total').styles(
      raw: {'font-size': '14px', 'color': '#64748B', 'margin-top': '4px'},
    ),
    css('.progress-bar-container').styles(
      raw: {
        'height': '8px',
        'background-color': '#E2E8F0',
        'border-radius': '4px',
        'margin-top': '16px',
        'margin-bottom': '8px',
        'overflow': 'hidden',
      },
    ),
    css('.progress-bar-fill').styles(
      raw: {
        'height': '100%',
        'background-color': '#3B82F6',
        'border-radius': '4px',
        'transition': 'width 0.4s ease-in-out',
      },
    ),
    css('.percentage-label').styles(
      raw: {
        'font-size': '12px',
        'color': '#64748B',
        'margin-bottom': '16px',
        'text-align': 'right',
      },
    ),
    css('.subitems').styles(
      raw: {
        'margin-top': '24px',
        'padding-top': '16px',
        'border-top': '1px solid #F1F5F9',
      },
    ),
    css('.subitem-row').styles(raw: {'padding': '8px 0'}),
    css('.subitem-info').styles(
      raw: {
        'display': 'flex',
        'justify-content': 'space-between',
        'align-items': 'center',
        'margin-bottom': '4px',
      },
    ),
    css('.subitem-name').styles(
      raw: {'font-size': '14px', 'color': '#334155', 'font-weight': '500'},
    ),
    css('.subitem-amount').styles(
      raw: {'font-size': '14px', 'font-weight': '600', 'color': '#475569'},
    ),
  ];
}
