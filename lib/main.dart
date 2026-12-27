import 'package:flutter/material.dart';
import 'theme/liquid_glass_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PulseSkyApp());
}

class PulseSkyApp extends StatefulWidget {
  const PulseSkyApp({super.key});

  @override
  State<PulseSkyApp> createState() => _PulseSkyAppState();
}

class _PulseSkyAppState extends State<PulseSkyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PULSE SKY 2.0',
      debugShowCheckedModeBanner: false,
      theme: LiquidGlassTheme.light(),
      darkTheme: LiquidGlassTheme.dark(),
      themeMode: _themeMode,
      initialRoute: PulseSkyRoutes.shell,
      routes: {
        PulseSkyRoutes.shell: (_) => PulseSkyShell(
              isDark: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
            ),
      },
    );
  }
}

class PulseSkyShell extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const PulseSkyShell({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<PulseSkyShell> createState() => _PulseSkyShellState();
}

class _PulseSkyShellState extends State<PulseSkyShell> {
  int _currentIndex = 0;

  static const List<String> _titles = ['Home', 'Run', 'Chat', 'Music'];
  static const List<IconData> _icons = [
    Icons.home_rounded,
    Icons.directions_run_rounded,
    Icons.chat_bubble_rounded,
    Icons.music_note_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgTop =
        isDark ? LiquidGlassTokens.darkBgTop : LiquidGlassTokens.lightBgTop;
    final bgBottom =
        isDark ? LiquidGlassTokens.darkBgBottom : LiquidGlassTokens.lightBgBottom;

    return Scaffold(
      extendBody: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [bgTop, bgBottom],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _TopCapsuleHeader(
                title: _titles[_currentIndex],
                isDark: isDark,
                onToggleTheme: widget.onToggleTheme,
              ),
              Expanded(
                child: IndexedStack(
                  index: _currentIndex,
                  children: const [
                    _TabPlaceholder(
                      label: 'Home Hub',
                      subtitle: 'ONE WORLD. EVERY CONNECTION. — BADMOSH ready',
                    ),
                    _TabPlaceholder(
                      label: 'Run & Stories',
                      subtitle: 'GPS tracking, workouts & run stories contract',
                    ),
                    _TabPlaceholder(
                      label: 'Chat & QR',
                      subtitle: '1-to-1 messages & satyam_pulse_01 pairing',
                    ),
                    _TabPlaceholder(
                      label: 'Music Deck',
                      subtitle: 'Chat-linked tracks & playback queue',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _FloatingCapsuleNav(
        currentIndex: _currentIndex,
        labels: _titles,
        icons: _icons,
        onSelect: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _TopCapsuleHeader extends StatelessWidget {
  final String title;
  final bool isDark;
  final VoidCallback onToggleTheme;

  const _TopCapsuleHeader({
    required this.title,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: LiquidGlassSurface(
        radius: LiquidGlassTokens.capsuleRadius,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(
          children: [
            const Icon(Icons.blur_on_rounded, size: 20),
            const SizedBox(width: 8),
            Text(
              'PULSE SKY · $title',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const Spacer(),
            IconButton(
              onPressed: onToggleTheme,
              icon: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              ),
              tooltip: 'Toggle Liquid Glass theme',
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingCapsuleNav extends StatelessWidget {
  final int currentIndex;
  final List<String> labels;
  final List<IconData> icons;
  final ValueChanged<int> onSelect;

  const _FloatingCapsuleNav({
    required this.currentIndex,
    required this.labels,
    required this.icons,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(18, 0, 18, bottomInset + 12),
      child: LiquidGlassSurface(
        radius: LiquidGlassTokens.capsuleRadius,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(labels.length, (index) {
            final selected = index == currentIndex;
            return Expanded(
              child: InkWell(
                borderRadius:
                    BorderRadius.circular(LiquidGlassTokens.capsuleRadius),
                onTap: () => onSelect(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.22)
                        : Colors.transparent,
                    borderRadius:
                        BorderRadius.circular(LiquidGlassTokens.capsuleRadius),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icons[index], size: 20),
                      const SizedBox(height: 2),
                      Text(
                        labels[index],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _TabPlaceholder extends StatelessWidget {
  final String label;
  final String subtitle;

  const _TabPlaceholder({
    required this.label,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 108),
        child: LiquidGlassSurface(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
