import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onOpenRunTab;
  final VoidCallback? onOpenChatTab;
  final VoidCallback? onOpenMusicTab;

  const HomeScreen({
    super.key,
    this.onOpenRunTab,
    this.onOpenChatTab,
    this.onOpenMusicTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<String> _modes = <String>[
    'Running',
    'Walking',
    'Cycling',
    'Hiking',
    'Gym',
  ];

  int _selectedModeIndex = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final selectedMode = _modes[_selectedModeIndex];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 116),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PULSE SKY 2.0',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'ONE WORLD. EVERY CONNECTION.',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              letterSpacing: 1.0,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                LiquidCapsuleChip(
                  label: 'satyam_pulse_01',
                  icon: Icons.qr_code_2_rounded,
                  selected: true,
                  onTap: widget.onOpenChatTab ?? () {},
                ),
              ],
            ),
            const SizedBox(height: 20),
            LiquidGlassCard(
              borderRadius: 26,
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: scheme.primary.withValues(alpha: 0.14),
                    ),
                    child: Icon(
                      Icons.pets_rounded,
                      size: 34,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'BADMOSH',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.2,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$selectedMode focus ready for today.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
              'Workout Modes',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List<Widget>.generate(_modes.length, (index) {
                return LiquidCapsuleChip(
                  label: _modes[index],
                  selected: _selectedModeIndex == index,
                  onTap: () => setState(() => _selectedModeIndex = index),
                );
              }),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: LiquidGlassCard(
                    useBlur: false,
                    borderRadius: 22,
                    onTap: widget.onOpenRunTab,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.directions_run_rounded, color: scheme.primary),
                        const SizedBox(height: 12),
                        const Text(
                          'Run & Stories',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Activities & recap',
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: LiquidGlassCard(
                    useBlur: false,
                    borderRadius: 22,
                    onTap: widget.onOpenMusicTab,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.graphic_eq_rounded, color: scheme.primary),
                        const SizedBox(height: 12),
                        const Text(
                          'Music Deck',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Queued tracks',
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
