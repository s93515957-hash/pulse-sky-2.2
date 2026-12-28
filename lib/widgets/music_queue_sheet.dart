import 'package:flutter/material.dart';
import 'liquid_glass_card.dart';
import 'music_track_tile.dart';

class MusicQueueSheet extends StatelessWidget {
  final List<LocalMediaTrack> tracks;
  final int currentIndex;
  final bool audioOnlyMp4;
  final bool showStickers;
  final ValueChanged<int> onSelectTrack;
  final ValueChanged<bool> onAudioOnlyChanged;
  final ValueChanged<bool> onStickersChanged;
  final VoidCallback onClearCustomAdded;

  const MusicQueueSheet({
    super.key,
    required this.tracks,
    required this.currentIndex,
    required this.audioOnlyMp4,
    required this.showStickers,
    required this.onSelectTrack,
    required this.onAudioOnlyChanged,
    required this.onStickersChanged,
    required this.onClearCustomAdded,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: LiquidGlassCard(
        borderRadius: 28,
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Offline Queue & Deck Options',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                TextButton(
                  onPressed: onClearCustomAdded,
                  child: const Text('Reset'),
                ),
              ],
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('MP4 Audio-Only Mode'),
              subtitle: const Text('Play MP4 tracks without video frames'),
              value: audioOnlyMp4,
              onChanged: onAudioOnlyChanged,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('Vintage Stickers'),
              subtitle: const Text('Show BADMOSH & format badges on deck'),
              value: showStickers,
              onChanged: onStickersChanged,
            ),
            const Divider(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 260),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: tracks.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final track = tracks[index];
                  final selected = index == currentIndex;
                  return ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    tileColor: selected
                        ? scheme.primary.withValues(alpha: 0.16)
                        : null,
                    leading: Icon(
                      selected
                          ? Icons.play_circle_fill_rounded
                          : Icons.queue_music_rounded,
                      color: scheme.primary,
                    ),
                    title: Text(track.title),
                    subtitle: Text(
                      '${track.formatBadge} • ${track.artistOrFolder} • ${track.durationLabel}',
                    ),
                    onTap: () {
                      onSelectTrack(index);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
