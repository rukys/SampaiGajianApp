import 'package:sampai_gajian/core/engine/money.dart';
import 'package:test/test.dart';

void main() {
  group('ratePortionRupiah', () {
    test('returns the exact portion when it divides evenly', () {
      expect(ratePortionRupiah(amountRupiah: 1000000, ratePerMillion: 1000), 1000);
    });

    test('rounds a fractional rupiah up', () {
      expect(ratePortionRupiah(amountRupiah: 333333, ratePerMillion: 1000), 334);
    });

    test('returns zero for a zero amount', () {
      expect(ratePortionRupiah(amountRupiah: 0, ratePerMillion: 1000), 0);
    });

    test('returns zero for a negative amount', () {
      expect(ratePortionRupiah(amountRupiah: -5000, ratePerMillion: 1000), 0);
    });

    test('returns zero for a zero rate', () {
      expect(ratePortionRupiah(amountRupiah: 500000, ratePerMillion: 0), 0);
    });

    test('stays exact for large amounts', () {
      expect(ratePortionRupiah(amountRupiah: 900000000, ratePerMillion: 40000), 36000000);
    });
  });

  group('dailyInterestRupiah', () {
    test('charges 0.1 percent per day as 1000 per million', () {
      expect(dailyInterestRupiah(principalRupiah: 500000, ratePerMillionPerDay: 1000), 500);
    });
  });
}
