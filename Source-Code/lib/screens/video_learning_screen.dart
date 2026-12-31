import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _VideoLesson {
  const _VideoLesson({
    required this.title,
    required this.category,
    required this.duration,
    required this.summary,
    required this.keyPoints,
    required this.icon,
  });

  final String title;
  final String category;
  final String duration;
  final String summary;
  final List<String> keyPoints;
  final IconData icon;
}

class VideoLearningScreen extends StatefulWidget {
  const VideoLearningScreen({super.key});

  @override
  State<VideoLearningScreen> createState() => _VideoLearningScreenState();
}

class _VideoLearningScreenState extends State<VideoLearningScreen> {
  String _selectedCategory = 'All';

  static const _categories = <String>[
    'All',
    'Extinguisher Safety',
    'Fire Prevention',
    'Emergency Response',
  ];

  static const _videos = <_VideoLesson>[
    _VideoLesson(
      title: 'How to Use a Fire Extinguisher (P.A.S.S.)',
      category: 'Extinguisher Safety',
      duration: '03:45',
      summary: 'A step-by-step visual walkthrough of Pull, Aim, Squeeze, and Sweep.',
      keyPoints: [
        'Pull the safety pin to break the tamper seal.',
        'Aim the nozzle low at the base of the fire.',
        'Squeeze the lever evenly and sweep side to side.',
        'Always keep a clear exit route behind you.',
      ],
      icon: Icons.fire_extinguisher_rounded,
    ),
    _VideoLesson(
      title: 'Choosing the Right Extinguisher (Class A–K)',
      category: 'Extinguisher Safety',
      duration: '04:20',
      summary: 'Understand water, foam, CO₂, dry powder, and wet chemical extinguishers.',
      keyPoints: [
        'Never use water on electrical (Class C) or grease (Class K) fires.',
        'CO₂ leaves no residue and is ideal for electrical rooms.',
        'Wet chemical units are designed specifically for cooking oils.',
      ],
      icon: Icons.category_rounded,
    ),
    _VideoLesson(
      title: 'Kitchen Fire Prevention Essentials',
      category: 'Fire Prevention',
      duration: '02:55',
      summary: 'Simple habits that prevent the most common household fires.',
      keyPoints: [
        'Never leave cooking unattended on the stove.',
        'Keep towels, curtains, and paper away from burners.',
        'Smother small pan fires with a lid or fire blanket.',
      ],
      icon: Icons.soup_kitchen_rounded,
    ),
    _VideoLesson(
      title: 'Electrical Safety at Home & Office',
      category: 'Fire Prevention',
      duration: '03:15',
      summary: 'Avoid overloaded sockets, damaged cords, and hidden overheating risks.',
      keyPoints: [
        'Avoid daisy-chaining power strips.',
        'Replace frayed or warm cables immediately.',
        'Unplug high-wattage appliances when not in use.',
      ],
      icon: Icons.electrical_services_rounded,
    ),
    _VideoLesson(
      title: 'Safe Evacuation & Smoke Survival',
      category: 'Emergency Response',
      duration: '04:05',
      summary: 'How to evacuate calmly during heavy smoke and protect everyone inside.',
      keyPoints: [
        'Stay low where the air is cooler and cleaner.',
        'Check closed doors with the back of your hand before opening.',
        'Always take the stairs and meet at your assembly point.',
      ],
      icon: Icons.directions_run_rounded,
    ),
  ];

  void _openVideo(_VideoLesson video) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.pureWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.slateBorder,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.darkNavy,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(video.icon, color: Colors.white12, size: 92),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(
                      color: AppTheme.fireRed,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: AppTheme.pureWhite,
                      size: 36,
                    ),
                  ),
                  Positioned(
                    right: 12,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        video.duration,
                        style: const TextStyle(
                          color: AppTheme.pureWhite,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              video.title,
              style: Theme.of(ctx)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(video.summary, style: const TextStyle(height: 1.35)),
            const SizedBox(height: 14),
            const Text(
              'Key Takeaways',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            ),
            const SizedBox(height: 8),
            ...video.keyPoints.map(
              (pt) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppTheme.safeGreen,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(pt, style: const TextStyle(fontSize: 13))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Close Preview'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? _videos
        : _videos.where((v) => v.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Video Learning')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((cat) {
                final selected = cat == _selectedCategory;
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
                    label: Text(cat),
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          ...filtered.map(
            (video) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _openVideo(video),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 130,
                        width: double.infinity,
                        color: AppTheme.darkNavy,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(video.icon, color: Colors.white12, size: 78),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                color: AppTheme.fireRed,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                color: AppTheme.pureWhite,
                                size: 30,
                              ),
                            ),
                            Positioned(
                              left: 12,
                              top: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.fireRed,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  video.category,
                                  style: const TextStyle(
                                    color: AppTheme.pureWhite,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 12,
                              bottom: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  video.duration,
                                  style: const TextStyle(
                                    color: AppTheme.pureWhite,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              video.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              video.summary,
                              style: const TextStyle(
                                fontSize: 12.5,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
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
