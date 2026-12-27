import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  final List> _tracks = const [
    {
      'title': 'Pulse Horizon',
      'artist': 'PULSE SKY Deck',
      'duration': '3:14',
    },
    {
      'title': 'Midnight Stride',
      'artist': 'BADMOSH Mix',
      'duration': '2:52',
    },
    {
      'title': 'Glassline Echo',
      'artist': 'satyam_pulse_01',
      'duration': '3:41',
    },
  ];

  int _currentIndex = 0;
  bool _isPlaying = false;

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
  }

  void _prevTrack() {
    setState(() {
      _currentIndex = (_currentIndex - 1 + _tracks.length) % _tracks.length;
      _isPlaying = true;
    });
  }

  void _nextTrack() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _tracks.length;
      _isPlaying = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final current = _tracks[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
          children: [
            Text(
              'Music Deck',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              _isPlaying ? 'Playing now' : 'Paused • Ready to queue',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 16),
            LiquidGlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: scheme.primary.withValues(alpha: 0.16),
                        ),
                        child: Icon(
                          Icons.music_note_rounded,
                          size: 30,
                          color: scheme.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              current['title']!,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${current['artist']!} • ${current['duration']!}',
                              style: TextStyle(
                                fontSize: 13,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: _prevTrack,
                        icon: const Icon(Icons.skip_previous_rounded, size: 30),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.tonal(
                        onPressed: _togglePlay,
                        style: FilledButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(14),
                        ),
                        icon: Icon(
                          _isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        onPressed: _nextTrack,
                        icon: const Icon(Icons.skip_next_rounded, size: 30),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Queue',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 10),
            ...List.generate(_tracks.length, (index) {
              final track = _tracks[index];
              final selected = index == _currentIndex;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: LiquidGlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  onTap: () => setState(() {
                    _currentIndex = index;
                    _isPlaying = true;
                  }),
                  child: Row(
                    children: [
                      Icon(
                        selected && _isPlaying
                            ? Icons.graphic_eq_rounded
                            : Icons.queue_music_rounded,
                        color: selected ? scheme.primary : scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              track['title']!,
                              style: TextStyle(
                                fontWeight:
                                    selected ? FontWeight.w700 : FontWeight.w500,
                                color: selected ? scheme.primary : null,
                              ),
                            ),
                            Text(
                              track['artist']!,
                              style: TextStyle(
                                fontSize: 12,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        track['duration']!,
                        style: TextStyle(
                          fontSize: 12,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
