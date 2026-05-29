import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/satellite.dart';
import '../widgets/space_card.dart';
import '../widgets/status_badge.dart';
import '../widgets/space_progress_bar.dart';
import '../widgets/stat_row.dart';

class SatellitesScreen extends StatefulWidget {
  const SatellitesScreen({super.key});

  @override
  State<SatellitesScreen> createState() => _SatellitesScreenState();
}

class _SatellitesScreenState extends State<SatellitesScreen> {
  late List<Satellite> _satellites;

  @override
  void initState() {
    super.initState();
    _satellites = MockData.satellites();
  }

  Color _healthColor(SatelliteHealth h) {
    switch (h) {
      case SatelliteHealth.nominal:  return AppTheme.accentGreen;
      case SatelliteHealth.warning:  return AppTheme.accentGold;
      case SatelliteHealth.critical: return AppTheme.accentRed;
    }
  }

  void _sendMaintenanceTeam(Satellite sat) {
    setState(() {
      sat.batteryPercent = 95;
      sat.fuelPercent    = 90;
      sat.health         = SatelliteHealth.nominal;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.build_rounded, color: AppTheme.accent),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Equipe de manutenção despachada para ${sat.name}!',
                style: const TextStyle(color: AppTheme.textPrimary),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppTheme.accent),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nominal  = _satellites.where((s) => s.health == SatelliteHealth.nominal).length;
    final warning  = _satellites.where((s) => s.health == SatelliteHealth.warning).length;
    final critical = _satellites.where((s) => s.health == SatelliteHealth.critical).length;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('SATÉLITES'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Summary row
          Row(
            children: [
              _SummaryBadge(label: 'Nominal', count: nominal, color: AppTheme.accentGreen),
              const SizedBox(width: 10),
              _SummaryBadge(label: 'Alerta',  count: warning,  color: AppTheme.accentGold),
              const SizedBox(width: 10),
              _SummaryBadge(label: 'Crítico', count: critical, color: AppTheme.accentRed),
            ],
          ),
          const SizedBox(height: 20),

          // Satellite cards
          ...List.generate(_satellites.length, (index) {
            final sat = _satellites[index];
            final hColor = _healthColor(sat.health);
            final needsAttention = sat.health != SatelliteHealth.nominal;

            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: SpaceCard(
                borderColor: hColor,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: hColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.satellite_alt_rounded, color: hColor, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(sat.name,
                                  style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15)),
                              Text(sat.operator,
                                  style: const TextStyle(
                                      color: AppTheme.textSecondary, fontSize: 11)),
                            ],
                          ),
                        ),
                        StatusBadge(label: sat.healthLabel, color: hColor),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Info stats
                    Row(
                      children: [
                        _InfoChip(
                          icon: Icons.layers_rounded,
                          label: sat.orbitType,
                        ),
                        const SizedBox(width: 8),
                        _InfoChip(
                          icon: Icons.height_rounded,
                          label: '${sat.altitudeKm.toStringAsFixed(0)} km',
                        ),
                        const SizedBox(width: 8),
                        _InfoChip(
                          icon: Icons.calendar_today_rounded,
                          label: sat.launchYear,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Progress bars
                    SpaceProgressBar(
                      label: 'Bateria',
                      percent: sat.batteryPercent,
                      color: sat.batteryPercent > 50
                          ? AppTheme.accentGreen
                          : sat.batteryPercent > 25
                              ? AppTheme.accentGold
                              : AppTheme.accentRed,
                    ),
                    const SizedBox(height: 8),
                    SpaceProgressBar(
                      label: 'Combustível',
                      percent: sat.fuelPercent,
                      color: sat.fuelPercent > 50
                          ? AppTheme.accent
                          : sat.fuelPercent > 20
                              ? AppTheme.accentGold
                              : AppTheme.accentRed,
                    ),

                    // Maintenance button
                    if (needsAttention) ...[
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _sendMaintenanceTeam(sat),
                          icon: const Icon(Icons.build_rounded, size: 16),
                          label: const Text(
                            'DESPACHAR EQUIPE DE MANUTENÇÃO',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: hColor.withOpacity(0.15),
                            foregroundColor: hColor,
                            side: BorderSide(color: hColor.withOpacity(0.5)),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ),
                    ],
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

class _SummaryBadge extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  const _SummaryBadge({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text('$count',
                style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w800)),
            Text(label,
                style: TextStyle(color: color.withOpacity(0.8), fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: AppTheme.textSecondary),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
        ],
      ),
    );
  }
}
