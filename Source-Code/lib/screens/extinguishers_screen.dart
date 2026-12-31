import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';

class ExtinguishersScreen extends StatefulWidget {
  const ExtinguishersScreen({super.key});

  @override
  State<ExtinguishersScreen> createState() => _ExtinguishersScreenState();
}

class _ExtinguishersScreenState extends State<ExtinguishersScreen> {
  int _activePassStep = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pass = FireWiseData.passSteps;

    return Scaffold(
      appBar: AppBar(title: const Text('Extinguishers & Fire Classes')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            'The P.A.S.S. Technique',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(pass.length, (index) {
                      final step = pass[index];
                      final selected = index == _activePassStep;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            showCheckmark: false,
                            selected: selected,
                            onSelected: (_) => setState(() => _activePassStep = index),
                            label: Center(
                              child: Text(
                                step.letter,
                                style: const TextStyle(fontWeight: FontWeight.w800),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: scheme.primaryContainer,
                        foregroundColor: scheme.primary,
                        child: Icon(pass[_activePassStep].icon),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pass[_activePassStep].title,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              pass[_activePassStep].description,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    height: 1.4,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: _activePassStep > 0
                            ? () => setState(() => _activePassStep--)
                            : null,
                        child: const Text('Previous'),
                      ),
                      Text('${_activePassStep + 1} / ${pass.length}'),
                      FilledButton.tonal(
                        onPressed: _activePassStep < pass.length - 1
                            ? () => setState(() => _activePassStep++)
                            : () => setState(() => _activePassStep = 0),
                        child: Text(_activePassStep < pass.length - 1 ? 'Next' : 'Restart'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Fire Classes (A – K)',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          ...FireWiseData.fireClasses.map(
            (info) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: info.color,
                            foregroundColor: Colors.white,
                            child: Text(
                              info.code,
                              style: const TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  info.name,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                                Text(
                                  info.examples,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Icon(info.icon, color: info.color),
                        ],
                      ),
                      const Divider(height: 20),
                      Text(
                        'Use: ${info.recommended}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        info.avoid,
                        style: TextStyle(color: scheme.error, fontSize: 13),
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
