import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ElectricalSafetyScreen extends StatelessWidget {
  const ElectricalSafetyScreen({super.key});

  static const _warningSigns = <String>[
    'Warm or discolored wall sockets, switches, or plug pins.',
    'Flickering lights or frequent circuit breaker / MCB trips.',
    'A burning plastic smell or faint buzzing from outlets.',
    'Sparks when plugging in or unplugging an appliance.',
  ];

  static const _preventionTips = <(String, String, IconData)>[
    (
      'Do not overload outlets',
      'Plug high-power appliances (heaters, irons, microwaves) directly into wall sockets — never daisy-chain power strips.',
      Icons.power_rounded,
    ),
    (
      'Inspect cords & chargers regularly',
      'Replace frayed, cracked, or exposed wires immediately. Avoid running cords under rugs or heavy furniture.',
      Icons.cable_rounded,
    ),
    (
      'Use certified appliances & surge protectors',
      'Choose ISI/certified chargers and switch off unused devices before leaving home or going to bed.',
      Icons.verified_user_rounded,
    ),
    (
      'Keep water away from electricity',
      'Never touch plugs, switches, or appliances with wet hands or near sinks.',
      Icons.water_drop_outlined,
    ),
    (
      'Call a licensed electrician',
      'Get faulty wiring, loose sockets, or outdated breaker panels inspected professionally.',
      Icons.build_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Electrical Fire Prevention')),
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
                Icon(Icons.bolt_rounded, color: AppTheme.amber, size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Electrical fires are classified as Class C fires. Never use water on live electrical equipment — cut power first if safe.',
                    style: TextStyle(color: AppTheme.pureWhite, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Early Warning Signs',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _warningSigns
                    .map(
                      (sign) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.warning_amber_rounded,
                              color: AppTheme.amber,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                sign,
                                style: const TextStyle(fontSize: 13, height: 1.35),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'How to Prevent Electrical Fires',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._preventionTips.map(
            (tip) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.darkNavy,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(tip.$3, color: AppTheme.pureWhite, size: 22),
                  ),
                  title: Text(
                    tip.$1,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(tip.$2),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.fireRed.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppTheme.fireRed.withValues(alpha: 0.5),
              ),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.cancel_rounded, color: AppTheme.fireRed, size: 24),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'If an electrical fire starts: turn off the main switch/MCB if safe, use a CO₂ or Dry Powder (ABC) extinguisher — NEVER water — and evacuate immediately while calling 101 / 112.',
                    style: TextStyle(
                      color: AppTheme.darkNavy,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      height: 1.38,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
