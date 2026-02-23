import 'package:test/test.dart';
import 'package:rozpocet_cr/utils/format.dart';

void main() {
  group('formatAmountCzk', () {
    test(
      'formats numbers >= 1 by rounding to nearest integer and adding thousands separators',
      () {
        expect(formatAmountCzk(1000), '1.000');
        expect(formatAmountCzk(34), '34');
        expect(formatAmountCzk(1350.148), '1.350');
        expect(formatAmountCzk(757.99), '758');
        expect(formatAmountCzk(105.206), '105');
        expect(formatAmountCzk(1200000), '1.200.000');
        expect(formatAmountCzk(1), '1');
      },
    );

    test('formats numbers < 1 with two decimal places and a comma', () {
      expect(formatAmountCzk(0.7), '0,70');
      expect(formatAmountCzk(0.1), '0,10');
      expect(formatAmountCzk(0.15), '0,15');
      expect(formatAmountCzk(0.118), '0,12');
    });

    test('formats 0', () {
      expect(formatAmountCzk(0), '0');
    });
  });
}
