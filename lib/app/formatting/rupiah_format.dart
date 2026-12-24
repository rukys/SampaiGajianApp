const _rupiahPrefix = 'Rp';
const _thousandsSeparator = '.';
const _digitsPerGroup = 3;

String formatRupiah(int amountRupiah) {
  final sign = amountRupiah < 0 ? '-' : '';
  return '$sign$_rupiahPrefix${_groupDigits(amountRupiah.abs().toString())}';
}

String formatRupiahChange(int changeRupiah) {
  final sign = changeRupiah > 0 ? '+' : '';
  return '$sign${formatRupiah(changeRupiah)}';
}

String formatSignedNumber(int change) => change > 0 ? '+$change' : '$change';

String _groupDigits(String digits) {
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    final digitsLeft = digits.length - index;
    if (index > 0 && digitsLeft % _digitsPerGroup == 0) {
      buffer.write(_thousandsSeparator);
    }
    buffer.write(digits[index]);
  }
  return buffer.toString();
}
