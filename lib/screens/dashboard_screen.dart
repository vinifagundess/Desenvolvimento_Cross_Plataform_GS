import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/mission.dart';
import '../models/satellite.dart';
import '../widgets/space_card.dart';
import '../widgets/status_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final missions   = MockData.missions();
    final satellites = MockData.satellites();

    final activeMissions = missions.where((m) => m.status == MissionStatus.inProgress).length;
    final scheduledMissions = missions.where((m) => m.status == MissionStatus.scheduled).length;
    final criticalSats = satellites.where((s) => s.health == SatelliteHealth.critical).length;
    final warningSats  = satellites.where((s) => s.health == SatelliteHealth.warning).length;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.rocket_launch_rounded, color: AppTheme.accent, size: 20),
            const SizedBox(width: 8),
            const Text('ORBIT X'),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.accentGreen.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.accentGreen.withOpacity(0.4)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6, height: 6,
                  decoration: const BoxDecoration(
                    color: AppTheme.accentGreen,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'ONLINE',
                  style: TextStyle(
                    color: AppTheme.accentGreen,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Header
          const Text(
            'Centro de Controle',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Visão geral das operações OrbitX',
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 24),

          // KPI Grid
          Row(
            children: [
              Expanded(child: _KpiCard(
                icon: Icons.rocket_launch_rounded,
                label: 'Missões Ativas',
                value: '$activeMissions',
                color: AppTheme.accent,
              )),
              const SizedBox(width: 12),
              Expanded(child: _KpiCard(
                icon: Icons.schedule_rounded,
                label: 'Agendadas',
                value: '$scheduledMissions',
                color: AppTheme.accentGold,
              )),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _KpiCard(
                icon: Icons.warning_amber_rounded,
                label: 'Sats em Alerta',
                value: '$warningSats',
                color: AppTheme.accentGold,
              )),
              const SizedBox(width: 12),
              Expanded(child: _KpiCard(
                icon: Icons.crisis_alert_rounded,
                label: 'Sats Críticos',
                value: '$criticalSats',
                color: AppTheme.accentRed,
              )),
            ],
          ),
          const SizedBox(height: 28),

          // Active missions section
          const Text(
            'MISSÕES EM PROGRESSO',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          ...missions
              .where((m) => m.status == MissionStatus.inProgress)
              .map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SpaceCard(
                      borderColor: AppTheme.accentGold,
                      child: Row(
                        children: [
                          Container(
                            width: 48, height: 48,
                            decoration: BoxDecoration(
                              color: AppTheme.accentGold.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.rocket_rounded, color: AppTheme.accentGold),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(m.name,
                                    style: const TextStyle(
                                        color: AppTheme.textPrimary,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14)),
                                const SizedBox(height: 2),
                                Text(m.destination,
                                    style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                              ],
                            ),
                          ),
                          StatusBadge(
                            label: m.statusLabel,
                            color: statusColor(m.statusLabel),
                          ),
                        ],
                      ),
                    ),
                  )),
          const SizedBox(height: 28),

          // Critical satellites
          const Text(
            'SATÉLITES QUE PRECISAM DE ATENÇÃO',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          ...satellites
              .where((s) =>
                  s.health == SatelliteHealth.critical ||
                  s.health == SatelliteHealth.warning)
              .map((s) {
                final color = s.health == SatelliteHealth.critical
                    ? AppTheme.accentRed
                    : AppTheme.accentGold;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SpaceCard(
                    borderColor: color,
                    child: Row(
                      children: [
                        Container(
                          width: 48, height: 48,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.satellite_alt_rounded, color: color),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.name,
                                  style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14)),
                              Text('${s.orbitType} • ${s.altitudeKm.toStringAsFixed(0)} km',
                                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                            ],
                          ),
                        ),
                        StatusBadge(label: s.healthLabel, color: color),
                      ],
                    ),
                  ),
                );
              }),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _KpiCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
