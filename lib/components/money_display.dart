import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';
import '../utils/currency.dart';

class MoneyDisplay extends StatelessComponent {
  final double amountCzk;
  final bool compact;

  const MoneyDisplay({required this.amountCzk, this.compact = false});

  @override
  Component build(BuildContext context) {
    if (amountCzk <= 0) {
      return Component.text('');
    }

    // Handle fractional amounts strictly less than 1 CZK
    if (amountCzk < 1.0) {
      final percentage = (amountCzk * 100).clamp(0, 100).toStringAsFixed(1);
      final rawWidth = compact ? '32px' : '50px';
      // Use clip-path to crop a 1 CZK coin
      return div(classes: 'money-display ${compact ? 'compact' : ''}', [
        div(
          classes: 'fractional-wrapper',
          styles: Styles(
            raw: {
              'width': rawWidth,
              'height': rawWidth,
              'clip-path':
                  'polygon(0 0, $percentage% 0, $percentage% 100%, 0 100%)',
            },
          ),
          [
            img(
              src: 'money/1_CZK.png',
              alt: '$amountCzk Kč',
              classes: 'money-item coin denom-1',
            ),
          ],
        ),
      ]);
    }

    final list = getDenominationList(amountCzk.floor());

    return div(
      classes: 'money-display ${compact ? 'compact' : ''}',
      list.map((denom) {
        String src;
        String type;
        if (denom >= 100) {
          src = 'money/${denom}CZK_obverse.jpg';
          type = 'note';
        } else {
          src = 'money/${denom}_CZK.png';
          type = 'coin';
        }

        return img(
          src: src,
          alt: '$denom Kč',
          classes: 'money-item $type denom-$denom',
        );
      }).toList(),
    );
  }

  @css
  static List<StyleRule> get styles => [
    css('.money-display').styles(
      raw: {
        'display': 'flex',
        'flex-wrap': 'wrap',
        'align-items': 'center',
        'gap': '8px',
        'margin': '8px 0',
      },
    ),
    css(
      '.money-display.compact',
    ).styles(raw: {'gap': '4px', 'margin': '2px 0'}),
    css('.money-item').styles(
      raw: {
        'box-shadow': '2px 2px 4px rgba(0,0,0,0.13)',
        'border-radius': '4px',
        'transition': 'transform 0.2s ease-in-out',
      },
    ),
    css('.money-item:hover').styles(raw: {'transform': 'scale(1.05)'}),
    css('.money-item.coin').styles(raw: {'border-radius': '50%'}),

    // Scale properties
    css('.money-item.note').styles(
      raw: {'height': 'calc(80px * var(--money-scale, 1))', 'width': 'auto'},
    ),
    css(
      '.money-display.compact .money-item.note',
    ).styles(raw: {'height': 'calc(50px * var(--money-scale, 1))'}),

    css('.money-item.coin').styles(
      raw: {
        'height': 'calc(50px * var(--money-scale, 1))',
        'width': 'calc(50px * var(--money-scale, 1))',
      },
    ),
    css('.money-display.compact .money-item.coin').styles(
      raw: {
        'height': 'calc(32px * var(--money-scale, 1))',
        'width': 'calc(32px * var(--money-scale, 1))',
      },
    ),

    css('.money-item.denom-1').styles(raw: {'height': '40px', 'width': '40px'}),
    css('.money-item.denom-2').styles(raw: {'height': '42px', 'width': '42px'}),
    css('.money-item.denom-5').styles(raw: {'height': '46px', 'width': '46px'}),
    css(
      '.money-item.denom-10',
    ).styles(raw: {'height': '50px', 'width': '50px'}),
    css(
      '.money-item.denom-20',
    ).styles(raw: {'height': '52px', 'width': '52px'}),
    css(
      '.money-item.denom-50',
    ).styles(raw: {'height': '56px', 'width': '56px'}),

    css(
      '.money-display.compact .money-item.denom-1',
    ).styles(raw: {'height': '24px', 'width': '24px'}),
    css(
      '.money-display.compact .money-item.denom-2',
    ).styles(raw: {'height': '26px', 'width': '26px'}),
    css(
      '.money-display.compact .money-item.denom-5',
    ).styles(raw: {'height': '30px', 'width': '30px'}),
    css(
      '.money-display.compact .money-item.denom-10',
    ).styles(raw: {'height': '32px', 'width': '32px'}),
    css(
      '.money-display.compact .money-item.denom-20',
    ).styles(raw: {'height': '34px', 'width': '34px'}),
    css(
      '.money-display.compact .money-item.denom-50',
    ).styles(raw: {'height': '36px', 'width': '36px'}),

    css('.money-item.denom-100').styles(raw: {'height': '76px'}),
    css('.money-item.denom-200').styles(raw: {'height': '78px'}),
    css('.money-item.denom-500').styles(raw: {'height': '80px'}),
    css('.money-item.denom-1000').styles(raw: {'height': '84px'}),
    css('.money-item.denom-2000').styles(raw: {'height': '88px'}),
    css('.money-item.denom-5000').styles(raw: {'height': '92px'}),
  ];
}
