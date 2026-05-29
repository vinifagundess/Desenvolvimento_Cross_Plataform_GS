class Mineral {
  final String name;
  final double percentageComposition;
  final double valuePerTon; // USD

  const Mineral({
    required this.name,
    required this.percentageComposition,
    required this.valuePerTon,
  });
}

class Asteroid {
  final String id;
  final String name;
  final String classification;
  final double diameterKm;
  final double distanceAU;
  final double estimatedMassKilotons;
  final List<Mineral> minerals;
  bool isTargeted;

  Asteroid({
    required this.id,
    required this.name,
    required this.classification,
    required this.diameterKm,
    required this.distanceAU,
    required this.estimatedMassKilotons,
    required this.minerals,
    this.isTargeted = false,
  });

  double get totalEstimatedValueTrillion {
    double total = 0;
    for (final m in minerals) {
      total += (estimatedMassKilotons * 1000 * m.percentageComposition / 100) * m.valuePerTon;
    }
    return total / 1e12;
  }
}
