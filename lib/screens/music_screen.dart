import 'package:flutter/material.dart';
import '../theme/liquid_glass_theme.dart';
import '../widgets/badmosh_mascot.dart';

class MusicTrackItem {
  final String title;
  final String artist;
  final String duration;
  final String sharedBy;

  const MusicTrackItem({
    required this.title,
    required this.artist,
    required this.duration,
    required this.sharedBy,
  });
}

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  int _activeIndex = 0;
  bool _isPlaying = false;

  static const List<MusicTrackItem> _queue = [
    MusicTrackItem(
      title: 'Skyline Drift',
      artist: 'PULSE Deck',
      duration: '03:18',
      sharedBy: 'satyam_pulse_01',
    ),
    MusicTrackItem(
      title: 'Glass Horizon',
      artist: 'Midnight Synth',
      duration: '02:54',
      sharedBy: 'BADMOSH',
    ),
    MusicTrackItem(
      title: 'Morning Cadence',
      artist: 'Run Club Mix',
      duration: '03:42',
      sharedBy: '1-to-1 Chat',
    ),
  ];

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
  }

  void _selectTrack(int index) {
    setState(() {
      _activeIndex = index;
      _isPlaying = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final current = _queue[_activeIndex];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 112),
      children: [
        BadmoshMascotCard(
          mood: _isPlaying ? BadmoshMood.vibing : BadmoshMood.idle,
          statusNote: _isPlaying
              ? 'Playing ${current.title} (${current.duration})'
              : 'Queue paused · Pick a chat-linked track',
        ),
        const SizedBox(height: 12),
        LiquidGlassSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NOW PLAYING',
                style: textTheme.labelSmall?.copyWith(letterSpacing: 1.1),
              ),
              const SizedBox(height: 6),
              Text(
                current.title,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '${current.artist} · Shared by ${current.sharedBy}',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () {
                      final prev =
                          (_activeIndex - 1 + _queue.length) % _queue.length;
                      _selectTrack(prev);
                    },
                    icon: const Icon(Icons.skip_previous_rounded),
                  ),
                  const SizedBox(width: 10),
                  FilledButton.icon(
                    onPressed: _togglePlay,
                    icon: Icon(
                      _isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(_isPlaying ? 'Pause' : 'Play'),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filledTonal(
                    onPressed: () {
                      final next = (_activeIndex + 1) % _queue.length;
                      _selectTrack(next);
                    },
                    icon: const Icon(Icons.skip_next_rounded),
                  ),
                  const Spacer(),
                  Text(current.duration, style: textTheme.labelLarge),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Chat-Linked Queue',
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ...List.generate(_queue.length, (index) {
          final track = _queue[index];
          final active = index == _activeIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(LiquidGlassTokens.cardRadius),
              onTap: () => _selectTrack(index),
              child: LiquidGlassSurface(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Icon(
                      active && _isPlaying
                          ? Icons.graphic_eq_rounded
                          : Icons.music_note_rounded,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            track.title,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${track.artist} · ${track.sharedBy}',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Text(track.duration, style: textTheme.labelMedium),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
