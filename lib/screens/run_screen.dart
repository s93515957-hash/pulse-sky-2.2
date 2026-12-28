import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';
import 'live_run_screen.dart';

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

  int _selectedIndex = 0;
  double _dailyTargetKm = 5.0;
  double _completedTodayKm = 3.2;

  Future<void> _openLiveRun() async {
    final result = await Navigator.of(context).push<RunSessionResult>(
      MaterialPageRoute<RunSessionResult>(
        builder: (_) => LiveRunScreen(
          activityType: _activities[_selectedIndex],
          targetKm: _dailyTargetKm,
        ),
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      _completedTodayKm += result.distanceKm;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final activeMode = _activities[_selectedIndex];
    final progress = (_completedTodayKm / _dailyTargetKm).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 116),
          children: [
            Text(
              'Run Hub',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              'Daily summary & live session launcher',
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
              borderRadius: 26,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Today Summary',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      Text(
                        '${_completedTodayKm.toStringAsFixed(1)} / ${_dailyTargetKm.toStringAsFixed(1)} km',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: scheme.primary,
                          fontFeatures: const <FontFeature>[
                            FontFeature.tabularFigures(),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Target: ${_dailyTargetKm.toStringAsFixed(1)} km',
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _dailyTargetKm =
                                _dailyTargetKm >= 10.0 ? 3.0 : _dailyTargetKm + 1.0;
                          });
                        },
                        child: const Text('Adjust Target'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _openLiveRun,
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text('Start Live $activeMode'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

