String formatAmountCzk(num amountCzk) {
  if (amountCzk == 0) return '0';

  final sign = amountCzk < 0 ? '-' : '';
  final absAmount = amountCzk.abs();

  if (absAmount >= 1) {
    return sign + _splitThousands(absAmount.round().toString());
  }

  String asStr = absAmount.toStringAsFixed(20);
  int firstNonZero = -1;
  int dotIndex = asStr.indexOf('.');
  for (int i = dotIndex + 1; i < asStr.length; i++) {
    if (asStr[i] != '0') {
      firstNonZero = i;
      break;
    }
  }

  if (firstNonZero != -1) {
    int fractionDigits = (firstNonZero - dotIndex) + 1;
    // ensure at least 2 decimal places to look like currency (e.g. 0.50)
    if (fractionDigits < 2) fractionDigits = 2;
    return sign +
        absAmount.toStringAsFixed(fractionDigits).replaceAll('.', ',');
  }

  return '0';
}

String _splitThousands(String numberStr) {
  final buffer = StringBuffer();
  final len = numberStr.length;

  for (var i = 0; i < len; i++) {
    if (i > 0 && (len - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(numberStr[i]);
  }
  return buffer.toString();
}
