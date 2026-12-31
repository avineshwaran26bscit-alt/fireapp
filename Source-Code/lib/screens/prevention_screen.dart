import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';

class PreventionScreen extends StatelessWidget {
  const PreventionScreen({
    super.key,
    required this.checkedIds,
    required this.onToggle,
  });

  final Set<String> checkedIds;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final items = FireWiseData.preventionChecklist;
    final progress = items.isEmpty ? 0.0 : checkedIds.length / items.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Fire Prevention')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Home Safety Readiness',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppTheme.safeGreen,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                    color: AppTheme.safeGreen,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${checkedIds.length} of ${items.length} safety checks completed.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...items.map((item) {
            final checked = checkedIds.contains(item.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: checked,
                  onChanged: (_) => onToggle(item.id),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    item.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      decoration: checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('${item.area} • ${item.tip}'),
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
