import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';
import 'live_run_screen.dart';

class RunSummaryScreen extends StatefulWidget {
  final RunSessionResult result;

  const RunSummaryScreen({super.key, required this.result});

  @override
  State<RunSummaryScreen> createState() => _RunSummaryScreenState();
}

class _RunSummaryScreenState extends State<RunSummaryScreen> {
  bool _animateIn = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _animateIn = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final r = widget.result;
    final diff = r.distanceKm - r.targetKm;
    final achieved = diff >= 0;

    final statusMessage = achieved
        ? 'Target achieved! +${diff.toStringAsFixed(2)} km extra run.'
        : 'Ek din aur poora! Target se ${diff.abs().toStringAsFixed(2)} km reh gaye.';

    return Scaffold(
      appBar: AppBar(title: const Text('Finalize & Motivation')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AnimatedScale(
              scale: _animateIn ? 1.0 : 0.85,
              duration: const Duration(milliseconds: 450),
              curve: Curves.easeOutBack,
              child: AnimatedOpacity(
                opacity: _animateIn ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 350),
                child: LiquidGlassCard(
                  borderRadius: 28,
                  child: Column(
                    children: [
                      Icon(
                        achieved
                            ? Icons.emoji_events_rounded
                            : Icons.local_fire_department_rounded,
                        size: 56,
                        color: scheme.primary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        r.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        statusMessage,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Distance: ${r.distanceKm.toStringAsFixed(2)} km • Map: ${r.mapStyle} • Photos: ${r.photoCount}',
                        textAlign: TextAlign.center,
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
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
