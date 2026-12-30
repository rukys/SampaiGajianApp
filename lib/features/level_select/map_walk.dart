typedef MapWalk = ({int fromLevel, int toLevel, String portrait});

bool isOnWalk(MapWalk walk, int lowerLevel) {
  final (:fromLevel, :toLevel, portrait: _) = walk;
  return fromLevel < toLevel
      ? lowerLevel >= fromLevel && lowerLevel < toLevel
      : lowerLevel >= toLevel && lowerLevel < fromLevel;
}

({double start, double end}) walkIntervalFor(MapWalk walk, int lowerLevel) {
  final (:fromLevel, :toLevel, portrait: _) = walk;
  final roadCount = (toLevel - fromLevel).abs();
  final order = fromLevel < toLevel ? lowerLevel - fromLevel : fromLevel - 1 - lowerLevel;
  return (start: order / roadCount, end: (order + 1) / roadCount);
}
