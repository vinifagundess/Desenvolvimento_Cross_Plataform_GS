import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/mission.dart';
import '../widgets/space_card.dart';
import '../widgets/status_badge.dart';
import '../widgets/stat_row.dart';

class MissionsScreen extends StatefulWidget {
  const MissionsScreen({super.key});

  @override
  State<MissionsScreen> createState() => _MissionsScreenState();
}

class _MissionsScreenState extends State<MissionsScreen> {
  late List<Mission> _missions;
  MissionStatus? _filterStatus;

  @override
  void initState() {
    super.initState();
    _missions = MockData.missions();
  }

  List<Mission> get _filtered => _filterStatus == null
      ? _missions
      : _missions.where((m) => m.status == _filterStatus).toList();

  void _scheduleMission() {
    setState(() {
      _missions.add(Mission(
        id: 'ORX-00${_missions.length + 1}',
        name: 'Missão Nova ${_missions.length + 1}',
        destination: 'Órbita LEO',
        objective: 'Missão de reconhecimento orbital',
        launchDate: '2026-06-01',
        duration: '14 dias',
        vehicle: 'OrbitX Falcon S',
        crewSize: 3,
        fuelTons: 120.0,
        estimatedValueBillion: 0.2,
        status: MissionStatus.scheduled,
      ));
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: AppTheme.accentGreen),
            const SizedBox(width: 10),
            Text(
              'Missão ORX-00${_missions.length} agendada com sucesso!',
              style: const TextStyle(color: AppTheme.textPrimary),
            ),
          ],
        ),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppTheme.accentGreen),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('MISSÕES'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _scheduleMission,
        backgroundColor: AppTheme.accent,
        foregroundColor: AppTheme.background,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'AGENDAR MISSÃO',
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1),
        ),
      ),
      body: Column(
        children: [
          // Filter chips
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              children: [
                _FilterChip(
                  label: 'Todas',
                  isSelected: _filterStatus == null,
                  onTap: () => setState(() => _filterStatus = null),
                  color: AppTheme.accent,
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Agendadas',
                  isSelected: _filterStatus == MissionStatus.scheduled,
                  onTap: () => setState(() => _filterStatus = MissionStatus.scheduled),
                  color: AppTheme.accent,
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Em Progresso',
                  isSelected: _filterStatus == MissionStatus.inProgress,
                  onTap: () => setState(() => _filterStatus = MissionStatus.inProgress),
                  color: AppTheme.accentGold,
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Concluídas',
                  isSelected: _filterStatus == MissionStatus.completed,
                  onTap: () => setState(() => _filterStatus = MissionStatus.completed),
                  color: AppTheme.accentGreen,
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Abortadas',
                  isSelected: _filterStatus == MissionStatus.aborted,
                  onTap: () => setState(() => _filterStatus = MissionStatus.aborted),
                  color: AppTheme.accentRed,
                ),
              ],
            ),
          ),

          // Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Row(
              children: [
                Text(
                  '${_filtered.length} missão(ões)',
                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              itemCount: _filtered.length,
              itemBuilder: (context, index) {
                final mission = _filtered[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SpaceCard(
                    onTap: () => _showMissionDetail(context, mission),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.surfaceLight,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                mission.id,
                                style: const TextStyle(
                                  color: AppTheme.accent,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                            const Spacer(),
                            StatusBadge(
                              label: mission.statusLabel,
                              color: statusColor(mission.statusLabel),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          mission.name,
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on_rounded, size: 13, color: AppTheme.textSecondary),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                mission.destination,
                                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Divider(color: AppTheme.border, height: 1),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _MissionStat(
                                icon: Icons.people_rounded,
                                label: 'Tripulação',
                                value: mission.crewSize == 0 ? 'Não tripulada' : '${mission.crewSize} pessoas',
                              ),
                            ),
                            Expanded(
                              child: _MissionStat(
                                icon: Icons.timer_rounded,
                                label: 'Duração',
                                value: mission.duration,
                              ),
                            ),
                            Expanded(
                              child: _MissionStat(
                                icon: Icons.attach_money_rounded,
                                label: 'Valor Est.',
                                value: 'US\$ ${mission.estimatedValueBillion}B',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showMissionDetail(BuildContext context, Mission mission) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.65,
        maxChildSize: 0.92,
        minChildSize: 0.4,
        expand: false,
        builder: (_, scrollCtrl) => ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.all(24),
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Text(mission.name,
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w800)),
                ),
                StatusBadge(label: mission.statusLabel, color: statusColor(mission.statusLabel)),
              ],
            ),
            const SizedBox(height: 6),
            Text(mission.objective,
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.5)),
            const SizedBox(height: 24),
            StatRow(icon: Icons.tag_rounded, label: 'ID da Missão', value: mission.id),
            StatRow(icon: Icons.location_on_rounded, label: 'Destino', value: mission.destination),
            StatRow(icon: Icons.calendar_today_rounded, label: 'Lançamento', value: mission.launchDate),
            StatRow(icon: Icons.timer_rounded, label: 'Duração', value: mission.duration),
            StatRow(icon: Icons.rocket_rounded, label: 'Veículo', value: mission.vehicle),
            StatRow(
              icon: Icons.people_rounded,
              label: 'Tripulação',
              value: mission.crewSize == 0 ? 'Não tripulada' : '${mission.crewSize} membros',
            ),
            StatRow(
              icon: Icons.local_gas_station_rounded,
              label: 'Combustível',
              value: '${mission.fuelTons.toStringAsFixed(1)} t',
            ),
            StatRow(
              icon: Icons.attach_money_rounded,
              label: 'Valor Estimado',
              value: 'US\$ ${mission.estimatedValueBillion}B',
              valueColor: AppTheme.accentGold,
            ),
          ],
        ),
      ),
    );
  }
}

class _MissionStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _MissionStat({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 16, color: AppTheme.textSecondary),
        const SizedBox(height: 4),
        Text(value,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: AppTheme.textPrimary, fontSize: 11, fontWeight: FontWeight.w600)),
        Text(label,
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 10)),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color color;
  const _FilterChip(
      {required this.label, required this.isSelected, required this.onTap, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.15) : AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : AppTheme.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? color : AppTheme.textSecondary,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
