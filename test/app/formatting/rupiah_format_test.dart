import 'package:sampai_gajian/app/formatting/rupiah_format.dart';
import 'package:test/test.dart';

void main() {
  test('rupiah uses dots between thousands and no space', () {
    expect(formatRupiah(0), 'Rp0');
    expect(formatRupiah(999), 'Rp999');
    expect(formatRupiah(412000), 'Rp412.000');
    expect(formatRupiah(1250000), 'Rp1.250.000');
  });

  test('negative rupiah puts the minus before Rp', () {
    expect(formatRupiah(-20000), '-Rp20.000');
  });

  test('a change shows its sign', () {
    expect(formatRupiahChange(15000), '+Rp15.000');
    expect(formatRupiahChange(-15000), '-Rp15.000');
    expect(formatRupiahChange(0), 'Rp0');
  });

  test('a stat change shows its sign', () {
    expect(formatSignedNumber(10), '+10');
    expect(formatSignedNumber(-15), '-15');
  });
}
