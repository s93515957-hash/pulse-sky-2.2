import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';
import 'live_run_screen.dart';
import 'run_summary_screen.dart';

class RunSubmitScreen extends StatefulWidget {
  final String activityType;
  final double distanceKm;
  final double targetKm;
  final Duration elapsed;

  const RunSubmitScreen({
    super.key,
    required this.activityType,
    required this.distanceKm,
    required this.targetKm,
    required this.elapsed,
  });

  @override
  State<RunSubmitScreen> createState() => _RunSubmitScreenState();
}

class _RunSubmitScreenState extends State<RunSubmitScreen> {
  late final TextEditingController _nameController;
  String _mapStyle = 'Full Route';
  int _photoCount = 1;

  static const List<String> _mapStyles = <String>[
    'Full Route',
    'Privacy Blur',
    'Route Only',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: 'Morning ${widget.activityType}',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveAndContinue() async {
    final result = RunSessionResult(
      title: _nameController.text.trim().isEmpty
          ? widget.activityType
          : _nameController.text.trim(),
      distanceKm: widget.distanceKm,
      targetKm: widget.targetKm,
      elapsed: widget.elapsed,
      mapStyle: _mapStyle,
      photoCount: _photoCount,
    );

    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => RunSummaryScreen(result: result),
      ),
    );
    if (!mounted) return;
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Save Activity')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LiquidGlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Activity Name',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter activity title',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          LiquidGlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Photos',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    TextButton.icon(
                      onPressed: () => setState(() => _photoCount++),
                      icon: const Icon(Icons.add_a_photo_rounded, size: 18),
                      label: const Text('Add Photo'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: List<Widget>.generate(_photoCount, (index) {
                    return Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: scheme.surfaceContainerHighest,
                      ),
                      child: Center(child: Text('Img ${index + 1}')),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          LiquidGlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Map Save Style',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _mapStyles.map((style) {
                    return LiquidCapsuleChip(
                      label: style,
                      selected: _mapStyle == style,
                      onTap: () => setState(() => _mapStyle = style),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _saveAndContinue,
            icon: const Icon(Icons.check_circle_rounded),
            label: const Text('Save & Finalize'),
          ),
        ],
      ),
    );
  }
}
