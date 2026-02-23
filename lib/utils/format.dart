String formatAmountCzk(num amountCzk) {
  if (amountCzk == 0) return '0';
  if (amountCzk >= 1) {
    return _splitThousands(amountCzk.round().toString());
  }
  return amountCzk.toStringAsFixed(2).replaceAll('.', ',');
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
