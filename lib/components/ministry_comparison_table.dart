import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';
import '../models/budget.dart';

class MinistryComparisonTable extends StatelessComponent {
  final List<BudgetMinistry> ministries;

  const MinistryComparisonTable({required this.ministries});

  @override
  Component build(BuildContext context) {
    return div(classes: 'ministry-comparison-card', [
      h3([Component.text('Porovnání kapitol')]),
      table(classes: 'comparison-table', [
        tbody([
          ...ministries.map((m) {
            return tr([
              td(classes: 'ministry-name-col', [Component.text(m.name)]),
              td(classes: 'progress-col', [
                div(classes: 'progress-bar-container-small', [
                  div(
                    classes: 'progress-bar-fill-small',
                    styles: Styles(
                      raw: {'width': '${m.percentage.toStringAsFixed(2)}%'},
                    ),
                    [],
                  ),
                ]),
              ]),
            ]);
          }),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.ministry-comparison-card').styles(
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
    css('.ministry-comparison-card h3').styles(
      raw: {
        'margin': '0 0 8px 0',
        'font-size': '22px',
        'font-weight': '700',
        'color': '#0F172A',
      },
    ),
    css('.comparison-table').styles(
      raw: {'width': '100%', 'border-collapse': 'collapse', 'border': 'none'},
    ),
    css(
      '.comparison-table td',
    ).styles(raw: {'padding': '8px 12px', 'border': 'none'}),
    css('.ministry-name-col').styles(
      raw: {
        'text-align': 'right',
        'width': '40%',
        'font-size': '14px',
        'font-weight': '500',
        'color': '#334155',
        'vertical-align': 'middle',
      },
    ),
    css(
      '.progress-col',
    ).styles(raw: {'width': '60%', 'vertical-align': 'middle'}),
    css('.progress-bar-container-small').styles(
      raw: {
        'height': '12px',
        'background-color': '#E2E8F0',
        'border-radius': '6px',
        'width': '100%',
        'overflow': 'hidden',
      },
    ),
    css('.progress-bar-fill-small').styles(
      raw: {
        'height': '100%',
        'background-color': '#3B82F6',
        'border-radius': '6px',
        'transition': 'width 0.4s ease-in-out',
      },
    ),
  ];
}
