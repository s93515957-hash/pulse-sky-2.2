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
  final List<String> _modes = const [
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
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PULSE SKY 2.0',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(
                      'ONE WORLD. EVERY CONNECTION.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            letterSpacing: 0.8,
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
                LiquidCapsuleChip(
                  label: 'satyam_pulse_01',
                  icon: Icons.qr_code_2_rounded,
                  selected: true,
                  onTap: widget.onOpenChatTab ?? () {},
                ),
              ],
            ),
            const SizedBox(height: 18),
            LiquidGlassCard(
              child: Row(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: scheme.primary.withValues(alpha: 0.16),
                    ),
                    child: Icon(
                      Icons.pets_rounded,
                      size: 36,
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
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Mode: $selectedMode • Ready for your next session.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Workout Modes',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(_modes.length, (index) {
                return LiquidCapsuleChip(
                  label: _modes[index],
                  selected: _selectedModeIndex == index,
                  onTap: () => setState(() => _selectedModeIndex = index),
                );
              }),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: LiquidGlassCard(
                    onTap: widget.onOpenRunTab,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.directions_run_rounded, color: scheme.primary),
                        const SizedBox(height: 10),
                        const Text(
                          'Run & Stories',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Track & share',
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
                    onTap: widget.onOpenMusicTab,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.graphic_eq_rounded, color: scheme.primary),
                        const SizedBox(height: 10),
                        const Text(
                          'Music Deck',
                          style: TextStyle(fontWeight: FontWeight.w700),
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
