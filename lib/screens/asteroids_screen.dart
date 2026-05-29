import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/asteroid.dart';
import '../widgets/space_card.dart';

class AsteroidsScreen extends StatefulWidget {
  const AsteroidsScreen({super.key});

  @override
  State<AsteroidsScreen> createState() => _AsteroidsScreenState();
}

class _AsteroidsScreenState extends State<AsteroidsScreen> {
  late List<Asteroid> _asteroids;
  String _sortBy = 'value';

  @override
  void initState() {
    super.initState();
    _asteroids = MockData.asteroids();
    _sort();
  }

  void _sort() {
    setState(() {
      if (_sortBy == 'value') {
        _asteroids.sort((a, b) =>
            b.totalEstimatedValueTrillion.compareTo(a.totalEstimatedValueTrillion));
      } else if (_sortBy == 'distance') {
        _asteroids.sort((a, b) => a.distanceAU.compareTo(b.distanceAU));
      } else if (_sortBy == 'size') {
        _asteroids.sort((a, b) => b.diameterKm.compareTo(a.diameterKm));
      }
    });
  }

  void _toggleTarget(Asteroid asteroid) {
    setState(() => asteroid.isTargeted = !asteroid.isTargeted);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          asteroid.isTargeted
              ? '🎯 ${asteroid.name} marcado como alvo de mineração!'
              : '✖ ${asteroid.name} removido dos alvos.',
          style: const TextStyle(color: AppTheme.textPrimary),
        ),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: asteroid.isTargeted ? AppTheme.accentGold : AppTheme.border,
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final targetedCount = _asteroids.where((a) => a.isTargeted).length;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('ASTEROIDES'),
        actions: [
          if (targetedCount > 0)
            Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.accentGold.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.accentGold.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.my_location_rounded, color: AppTheme.accentGold, size: 13),
                  const SizedBox(width: 5),
                  Text(
                    '$targetedCount alvo(s)',
                    style: const TextStyle(
                      color: AppTheme.accentGold,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Sort bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                const Text('Ordenar:', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                const SizedBox(width: 10),
                _SortChip(
                  label: 'Valor',
                  isSelected: _sortBy == 'value',
                  onTap: () { _sortBy = 'value'; _sort(); },
                ),
                const SizedBox(width: 6),
                _SortChip(
                  label: 'Distância',
                  isSelected: _sortBy == 'distance',
                  onTap: () { _sortBy = 'distance'; _sort(); },
                ),
                const SizedBox(width: 6),
                _SortChip(
                  label: 'Tamanho',
                  isSelected: _sortBy == 'size',
                  onTap: () { _sortBy = 'size'; _sort(); },
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              itemCount: _asteroids.length,
              itemBuilder: (context, index) {
                final asteroid = _asteroids[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: SpaceCard(
                    borderColor: asteroid.isTargeted
                        ? AppTheme.accentGold
                        : AppTheme.border,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 44, height: 44,
                              decoration: BoxDecoration(
                                color: AppTheme.surfaceLight,
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: asteroid.isTargeted
                                      ? AppTheme.accentGold
                                      : AppTheme.border,
                                ),
                              ),
                              child: Icon(
                                Icons.blur_circular_rounded,
                                color: asteroid.isTargeted
                                    ? AppTheme.accentGold
                                    : AppTheme.textSecondary,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    asteroid.name,
                                    style: TextStyle(
                                      color: asteroid.isTargeted
                                          ? AppTheme.accentGold
                                          : AppTheme.textPrimary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    asteroid.classification,
                                    style: const TextStyle(
                                        color: AppTheme.textSecondary, fontSize: 11),
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _toggleTarget(asteroid),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: asteroid.isTargeted
                                      ? AppTheme.accentGold.withOpacity(0.15)
                                      : AppTheme.surfaceLight,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: asteroid.isTargeted
                                        ? AppTheme.accentGold
                                        : AppTheme.border,
                                  ),
                                ),
                                child: Icon(
                                  asteroid.isTargeted
                                      ? Icons.my_location_rounded
                                      : Icons.add_location_alt_outlined,
                                  color: asteroid.isTargeted
                                      ? AppTheme.accentGold
                                      : AppTheme.textSecondary,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Stats row
                        Row(
                          children: [
                            _AsteroidStat(
                              label: 'Diâmetro',
                              value: '${asteroid.diameterKm} km',
                              icon: Icons.circle_outlined,
                            ),
                            _AsteroidStat(
                              label: 'Distância',
                              value: '${asteroid.distanceAU} UA',
                              icon: Icons.straight_rounded,
                            ),
                            _AsteroidStat(
                              label: 'Valor Est.',
                              value: '\$${asteroid.totalEstimatedValueTrillion.toStringAsFixed(1)}T',
                              icon: Icons.monetization_on_rounded,
                              valueColor: AppTheme.accentGreen,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Minerals
                        const Text(
                          'COMPOSIÇÃO MINERAL',
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: asteroid.minerals.map((m) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.surfaceLight,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppTheme.border),
                              ),
                              child: Text(
                                '${m.name} (${m.percentageComposition}%)',
                                style: const TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                            );
                          }).toList(),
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
}

class _AsteroidStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;
  const _AsteroidStat(
      {required this.label, required this.value, required this.icon, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 14, color: AppTheme.textSecondary),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? AppTheme.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(label,
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 10)),
        ],
      ),
    );
  }
}

class _SortChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _SortChip(
      {required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.accent.withOpacity(0.15) : AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.accent : AppTheme.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppTheme.accent : AppTheme.textSecondary,
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
