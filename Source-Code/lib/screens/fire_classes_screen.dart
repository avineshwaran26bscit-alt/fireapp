import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';

class FireClassesScreen extends StatelessWidget {
  const FireClassesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fire Classes Guide')),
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
                Icon(Icons.menu_book_rounded, color: AppTheme.fireRed, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Always match the extinguisher to the fire class. Using the wrong agent can spread the fire or cause electric shock.',
                    style: TextStyle(color: AppTheme.pureWhite, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Quick Compatibility Chart',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            clipBehavior: Clip.antiAlias,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(AppTheme.darkNavy),
                headingTextStyle: const TextStyle(
                  color: AppTheme.pureWhite,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
                dataTextStyle: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.darkNavy,
                  fontWeight: FontWeight.w600,
                ),
                columnSpacing: 18,
                columns: const [
                  DataColumn(label: Text('Class')),
                  DataColumn(label: Text('Water')),
                  DataColumn(label: Text('Foam')),
                  DataColumn(label: Text('CO₂')),
                  DataColumn(label: Text('Powder')),
                  DataColumn(label: Text('Wet Chem')),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text('A (Solids)')),
                    DataCell(Text('✅')),
                    DataCell(Text('✅')),
                    DataCell(Text('⚠️')),
                    DataCell(Text('✅')),
                    DataCell(Text('✅')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('B (Liquids)')),
                    DataCell(Text('❌')),
                    DataCell(Text('✅')),
                    DataCell(Text('✅')),
                    DataCell(Text('✅')),
                    DataCell(Text('❌')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('C (Electrical)')),
                    DataCell(Text('❌')),
                    DataCell(Text('❌')),
                    DataCell(Text('✅')),
                    DataCell(Text('✅')),
                    DataCell(Text('❌')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('D (Metals)')),
                    DataCell(Text('❌')),
                    DataCell(Text('❌')),
                    DataCell(Text('❌')),
                    DataCell(Text('Spec.')),
                    DataCell(Text('❌')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('K (Cooking)')),
                    DataCell(Text('❌')),
                    DataCell(Text('❌')),
                    DataCell(Text('❌')),
                    DataCell(Text('❌')),
                    DataCell(Text('✅')),
                  ]),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Detailed Class Breakdown',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ...FireWiseData.fireClasses.map(
            (info) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: info.color,
                            foregroundColor: AppTheme.pureWhite,
                            child: Text(
                              info.code,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Class ${info.code} — ${info.name}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  'Examples: ${info.examples}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Icon(info.icon, color: info.color),
                        ],
                      ),
                      const Divider(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            color: AppTheme.safeGreen,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Suitable: ${info.recommended}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.cancel_rounded,
                            color: AppTheme.fireRed,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              info.avoid,
                              style: const TextStyle(
                                color: AppTheme.fireRedDark,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
