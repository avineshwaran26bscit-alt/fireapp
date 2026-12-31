import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FireHazardsScreen extends StatefulWidget {
  const FireHazardsScreen({super.key});

  @override
  State<FireHazardsScreen> createState() => _FireHazardsScreenState();
}

class _FireHazardsScreenState extends State<FireHazardsScreen> {
  String _selectedFilter = 'All';

  static const _filters = <String>['All', 'Homes', 'Public Places'];

  static const _hazards = <(String, String, String, String, String, IconData)>[
    (
      'Overloaded Electrical Outlets',
      'Homes',
      'HIGH RISK',
      'Warm sockets, flickering lights, buzzing plugs, or daisy-chained power strips.',
      'Plug high-wattage appliances directly into wall outlets and replace frayed cords immediately.',
      Icons.electrical_services_rounded,
    ),
    (
      'Unattended Cooking & Hot Oil',
      'Homes',
      'HIGH RISK',
      'Smoke rising from frying pans, grease buildup on stoves, or towels near burners.',
      'Stay in the kitchen while cooking on high heat and keep a lid or fire blanket nearby.',
      Icons.soup_kitchen_rounded,
    ),
    (
      'Gas Leaks & Faulty Stoves',
      'Homes',
      'HIGH RISK',
      'Strong sulfur/gas smell, hissing sounds near cylinders, or yellow stove flames.',
      'Do not flip electrical switches. Turn off the regulator, open windows, evacuate, and call 101 / 112.',
      Icons.propane_tank_rounded,
    ),
    (
      'Candles, Incense & Open Flames',
      'Homes',
      'MEDIUM RISK',
      'Lit flames placed near curtains, papers, bedding, or within reach of children.',
      'Use sturdy non-flammable holders and extinguish flames before leaving the room or sleeping.',
      Icons.whatshot_rounded,
    ),
    (
      'Blocked Exits & Cluttered Hallways',
      'Public Places',
      'HIGH RISK',
      'Boxes, furniture, or locked gates obstructing staircases and emergency doors in malls, hostels, or offices.',
      'Keep all escape routes wide open and unlocked from the inside at all times; report obstructions to staff.',
      Icons.block_rounded,
    ),
    (
      'Crowd Congestion Near Single Exits',
      'Public Places',
      'HIGH RISK',
      'Overcrowded venues with poorly marked exit signs or only one narrow exit door.',
      'Always identify two nearest exits when entering a cinema, mall, auditorium, or station.',
      Icons.groups_rounded,
    ),
    (
      'Flammable Liquids Near Heat',
      'Public Places',
      'MEDIUM RISK',
      'Fuels, paint thinners, or chemical containers stored in basements, labs, or near generators.',
      'Ensure flammables are sealed in approved, ventilated storage away from ignition sources.',
      Icons.local_gas_station_rounded,
    ),
    (
      'Missing or Expired Extinguishers',
      'Public Places',
      'MEDIUM RISK',
      'Empty extinguisher cabinets, red-zone pressure gauges, or expired service tags in corridors.',
      'Alert building management or security immediately so equipment is replaced and accessible.',
      Icons.fire_extinguisher_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedFilter == 'All'
        ? _hazards
        : _hazards.where((h) => h.$2 == _selectedFilter).toList();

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
                    'Identify common fire risks in homes and public places before they spark an emergency.',
                    style: TextStyle(color: AppTheme.pureWhite, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _filters.map((filter) {
                final selected = filter == _selectedFilter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: AppTheme.darkNavy,
                    labelStyle: TextStyle(
                      color: selected ? AppTheme.pureWhite : AppTheme.darkNavy,
                      fontWeight: FontWeight.w700,
                    ),
                    label: Text(filter),
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          ...filtered.map((hazard) {
            final isHigh = hazard.$3 == 'HIGH RISK';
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
                            child: Icon(hazard.$6, color: badgeColor, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hazard.$1,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  hazard.$2,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.navyMuted,
                                  ),
                                ),
                              ],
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
                              hazard.$3,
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
                        'Warning signs: ${hazard.$4}',
                        style: const TextStyle(fontSize: 13, height: 1.35),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'How to prevent: ${hazard.$5}',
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
