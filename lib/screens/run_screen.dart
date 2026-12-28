import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';

class RunScreen extends StatefulWidget {
  const RunScreen({super.key});

  @override
  State<RunScreen> createState() => _RunScreenState();
}

class _RunScreenState extends State<RunScreen> {
  static const List<String> _activities = <String>[
    'Running',
    'Walking',
    'Cycling',
    'Hiking',
    'Gym',
  ];

  static const List> _stories = >[
    <String, String>{
      'title': 'Morning 5K Loop',
      'meta': 'satyam_pulse_01 • 28:14',
    },
    <String, String>{
      'title': 'Evening Cool-Down Walk',
      'meta': 'BADMOSH Crew • 19:05',
    },
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final activeMode = _activities[_selectedIndex];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 116),
          children: [
            Text(
              'Run & Stories',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              'Active focus: $activeMode',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List<Widget>.generate(_activities.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: LiquidCapsuleChip(
                      label: _activities[index],
                      selected: _selectedIndex == index,
                      onTap: () => setState(() => _selectedIndex = index),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 18),
            LiquidGlassCard(
              borderRadius: 24,
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: scheme.primary.withValues(alpha: 0.14),
                    ),
                    child: Icon(
                      Icons.bolt_rounded,
                      color: scheme.primary,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$activeMode Session Ready',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'GPS deferred • Share recap in Chat',
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Run Stories',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 10),
            ..._stories.map(
              (story) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: LiquidGlassCard(
                  useBlur: false,
                  borderRadius: 20,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(Icons.auto_stories_rounded, color: scheme.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              story['title'] ?? '',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              story['meta'] ?? '',
                              style: TextStyle(
                                fontSize: 12,
                                color: scheme.onSurfaceVariant,
                                fontFeatures: const <FontFeature>[
                                  FontFeature.tabularFigures(),
                                ],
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
          ],
        ),
      ),
    );
  }
}

