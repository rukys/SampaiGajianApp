extension type const EventId(String value) {
  factory EventId.fromJson(String json) => EventId(json);

  String toJson() => value;
}

extension type const LevelId(String value) {
  factory LevelId.fromJson(String json) => LevelId(json);

  String toJson() => value;
}

extension type const LoanProductId(String value) {
  factory LoanProductId.fromJson(String json) => LoanProductId(json);

  String toJson() => value;
}

extension type const GamblingOfferId(String value) {
  factory GamblingOfferId.fromJson(String json) => GamblingOfferId(json);

  String toJson() => value;
}

extension type const InvestmentSchemeId(String value) {
  factory InvestmentSchemeId.fromJson(String json) => InvestmentSchemeId(json);

  String toJson() => value;
}

extension type const DailyActionId(String value) {
  factory DailyActionId.fromJson(String json) => DailyActionId(json);

  String toJson() => value;
}

extension type const SourceId(String value) {
  factory SourceId.fromJson(String json) => SourceId(json);

  static const pendingOfficialData = SourceId('pending_official_data');

  bool get isPendingOfficialData => value == pendingOfficialData.value;

  String toJson() => value;
}
