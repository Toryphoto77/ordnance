/// Canonical storage is metric (mm, g, m/s, bar inputs in psi).
/// Imperial is the default display system; converting never rewrites a stored
/// value and is always shown with an explicit unit.
enum UnitSystem { imperial, metric }

abstract final class Units {
  static const double _mmPerInch = 25.4;
  static const double _gPerOunce = 28.349523125;
  static const double _gPerPound = 453.59237;
  static const double _mpsPerFps = 0.3048;
  static const double _barPerPsi = 0.0689475729;

  static double mmToIn(double mm) => mm / _mmPerInch;
  static double inToMm(double inches) => inches * _mmPerInch;
  static double gToOz(double g) => g / _gPerOunce;
  static double gToLb(double g) => g / _gPerPound;
  static double fpsToMps(double fps) => fps * _mpsPerFps;
  static double psiToBar(double psi) => psi * _barPerPsi;

  /// Barrel and overall length. Below 1 m, metric is shown in mm.
  static String lengthFromMm(double mm, UnitSystem system) {
    if (system == UnitSystem.imperial) {
      return '${formatNumber(mmToIn(mm))} in';
    }
    return '${formatNumber(mm, maxDecimals: 1)} mm';
  }

  /// Firearm weight: pounds in imperial, grams in metric.
  static String weightFromG(double g, UnitSystem system) {
    if (system == UnitSystem.imperial) {
      return '${formatNumber(gToLb(g), maxDecimals: 2)} lb';
    }
    return '${formatNumber(g, maxDecimals: 0)} g';
  }

  static String velocityFromFps(double fps, UnitSystem system) {
    if (system == UnitSystem.imperial) {
      return '${formatNumber(fps, maxDecimals: 0)} fps';
    }
    return '${formatNumber(fpsToMps(fps), maxDecimals: 1)} m/s';
  }

  static String pressureFromPsi(double psi, UnitSystem system) {
    if (system == UnitSystem.imperial) {
      return '${formatNumber(psi, maxDecimals: 0)} psi';
    }
    return '${formatNumber(psiToBar(psi), maxDecimals: 1)} bar';
  }

  /// Distance: yards are the default for range work.
  static String distanceFromM(double meters, UnitSystem system) {
    if (system == UnitSystem.imperial) {
      return '${formatNumber(meters / 0.9144, maxDecimals: 0)} yd';
    }
    return '${formatNumber(meters, maxDecimals: 0)} m';
  }

  /// Trims trailing zeros but keeps at least one integer digit.
  static String formatNumber(double value, {int maxDecimals = 2}) {
    var text = value.toStringAsFixed(maxDecimals);
    if (text.contains('.')) {
      text = text.replaceFirst(RegExp(r'0+$'), '');
      text = text.replaceFirst(RegExp(r'\.$'), '');
    }
    return text;
  }
}
