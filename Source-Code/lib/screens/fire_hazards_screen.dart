import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FireHazardsScreen extends StatelessWidget {
  const FireHazardsScreen({super.key});

  static const _hazards = <(String, String, String, String, IconData)>[
    (
      'Overloaded Electrical Outlets',
      'HIGH RISK',
      'Warm sockets, flickering lights, buzzing plugs, or daisy-chained power strips.',
      'Plug high-wattage appliances directly into wall outlets and replace frayed cords immediately.',
      Icons.electrical_services_rounded,
    ),
    (
      'Unattended Cooking & Hot Oil',
      'HIGH RISK',
      'Smoke rising from frying pans, grease buildup on stoves, or towels near burners.',
      'Stay in the kitchen while cooking on high heat and keep a lid or fire blanket nearby.',
      Icons.soup_kitchen_rounded,
    ),
    (
      'Gas Leaks & Faulty Stoves',
      'HIGH RISK',
      'Strong sulfur/gas smell, hissing sounds near cylinders, or yellow stove flames.',
      'Do not flip electrical switches. Turn off the regulator, open windows, evacuate, and call 101 / 112.',
      Icons.propane_tank_rounded,
    ),
    (
      'Flammable Liquids Near Heat',
      'MEDIUM RISK',
      'Petrol, paint thinner, alcohol, or aerosol cans stored near heaters or stoves.',
      'Keep flammables sealed in cool, well-ventilated storage away from ignition sources.',
      Icons.local_gas_station_rounded,
    ),
    (
      'Blocked Exits & Cluttered Hallways',
      'MEDIUM RISK',
      'Boxes, furniture, or locked gates obstructing staircases and emergency doors.',
      'Keep all escape routes wide open and unlocked from the inside at all times.',
      Icons.block_rounded,
    ),
    (
      'Candles, Incense & Open Flames',
      'MEDIUM RISK',
      'Lit flames placed near curtains, papers, bedding, or within reach of children.',
      'Use sturdy non-flammable holders and extinguish flames before leaving the room or sleeping.',
      Icons.whatshot_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fire Hazard Awareness')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.darkNavy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_amber_rounded,
                    color: AppTheme.fireRed, size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Spot the hazard before it sparks a fire. Review these common risks at home, college, and the workplace.',
                    style: TextStyle(color: AppTheme.pureWhite, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ..._hazards.map((hazard) {
            final isHigh = hazard.$2 == 'HIGH RISK';
            final badgeColor = isHigh ? AppTheme.fireRed : AppTheme.amber;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: badgeColor.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(hazard.$5, color: badgeColor, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              hazard.$1,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: badgeColor,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              hazard.$2,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: isHigh
                                    ? AppTheme.pureWhite
                                    : AppTheme.darkNavy,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 18),
                      Text(
                        'Warning signs: ${hazard.$3}',
                        style: const TextStyle(fontSize: 13, height: 1.35),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'How to prevent: ${hazard.$4}',
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.darkNavy,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
