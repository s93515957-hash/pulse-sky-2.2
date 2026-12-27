import 'package:flutter/material.dart';
import '../theme/liquid_glass_theme.dart';
import '../widgets/badmosh_mascot.dart';

enum ActivityMode {
  run('Run'),
  walk('Walk'),
  cycle('Cycle'),
  hike('Hike'),
  gym('Gym');

  final String label;
  const ActivityMode(this.label);
}

class RunStoryItem {
  final String runner;
  final String summary;
  final String distance;

  const RunStoryItem({
    required this.runner,
    required this.summary,
    required this.distance,
  });
}

class RunScreen extends StatefulWidget {
  const RunScreen({super.key});

  @override
  State<RunScreen> createState() => _RunScreenState();
}

class _RunScreenState extends State<RunScreen> {
  ActivityMode _selectedMode = ActivityMode.run;
  bool _isTracking = false;
  int _elapsedSeconds = 0;

  static const List<RunStoryItem> _stories = [
    RunStoryItem(
      runner: 'satyam_pulse_01',
      summary: 'Morning loop · Liquid Glass pace check',
      distance: '3.4 km',
    ),
    RunStoryItem(
      runner: 'BADMOSH Crew',
      summary: 'Evening cooldown + QR story share',
      distance: '2.1 km',
    ),
  ];

  void _toggleTracking() {
    setState(() {
      _isTracking = !_isTracking;
      if (_isTracking) {
        _elapsedSeconds += 45;
      }
    });
  }

  String get _formattedDuration {
    final mins = (_elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_elapsedSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 112),
      children: [
        BadmoshMascotCard(
          mood: _isTracking ? BadmoshMood.running : BadmoshMood.idle,
          statusNote: _isTracking
              ? '${_selectedMode.label} active · $_formattedDuration'
              : 'Select workout mode & tap Start',
        ),
        const SizedBox(height: 12),
        LiquidGlassSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Workout Mode',
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ActivityMode.values.map((mode) {
                  final selected = mode == _selectedMode;
                  return ChoiceChip(
                    label: Text(mode.label),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedMode = mode),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isTracking ? 'Session Live' : 'Ready to Log',
                          style: textTheme.labelMedium,
                        ),
                        Text(
                          '${_selectedMode.label} · $_formattedDuration',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: _toggleTracking,
                    icon: Icon(
                      _isTracking
                          ? Icons.stop_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(_isTracking ? 'Stop' : 'Start'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Run Stories',
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ..._stories.map(
          (story) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: LiquidGlassSurface(
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome_rounded),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          story.runner,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(story.summary, style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                  Text(
                    story.distance,
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
