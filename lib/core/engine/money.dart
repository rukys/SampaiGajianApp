const ratePerMillionDenominator = 1000000;

int ratePortionRupiah({required int amountRupiah, required int ratePerMillion}) {
  if (amountRupiah <= 0 || ratePerMillion <= 0) {
    return 0;
  }
  final scaledAmount = amountRupiah * ratePerMillion;
  return (scaledAmount + ratePerMillionDenominator - 1) ~/ ratePerMillionDenominator;
}

int dailyInterestRupiah({required int principalRupiah, required int ratePerMillionPerDay}) {
  return ratePortionRupiah(amountRupiah: principalRupiah, ratePerMillion: ratePerMillionPerDay);
}
