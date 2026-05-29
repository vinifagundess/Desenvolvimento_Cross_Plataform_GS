enum MissionStatus { scheduled, inProgress, completed, aborted }

class Mission {
  final String id;
  final String name;
  final String destination;
  final String objective;
  final String launchDate;
  final String duration;
  final String vehicle;
  final int crewSize;
  final double fuelTons;
  final double estimatedValueBillion;
  MissionStatus status;

  Mission({
    required this.id,
    required this.name,
    required this.destination,
    required this.objective,
    required this.launchDate,
    required this.duration,
    required this.vehicle,
    required this.crewSize,
    required this.fuelTons,
    required this.estimatedValueBillion,
    required this.status,
  });

  String get statusLabel {
    switch (status) {
      case MissionStatus.scheduled:   return 'Agendada';
      case MissionStatus.inProgress:  return 'Em Progresso';
      case MissionStatus.completed:   return 'Concluída';
      case MissionStatus.aborted:     return 'Abortada';
    }
  }
}
