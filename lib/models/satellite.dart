enum SatelliteHealth { nominal, warning, critical }

class Satellite {
  final String id;
  final String name;
  final String operator;
  final String orbitType;
  final double altitudeKm;
  final String launchYear;
  final String purpose;
  double batteryPercent;
  double fuelPercent;
  SatelliteHealth health;

  Satellite({
    required this.id,
    required this.name,
    required this.operator,
    required this.orbitType,
    required this.altitudeKm,
    required this.launchYear,
    required this.purpose,
    required this.batteryPercent,
    required this.fuelPercent,
    required this.health,
  });

  String get healthLabel {
    switch (health) {
      case SatelliteHealth.nominal:  return 'Nominal';
      case SatelliteHealth.warning:  return 'Alerta';
      case SatelliteHealth.critical: return 'Crítico';
    }
  }
}
