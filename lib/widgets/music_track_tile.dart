import 'package:flutter/material.dart';
import 'liquid_glass_card.dart';

enum LocalMediaFormat { mp3, mp4 }

class LocalMediaTrack {
  final String id;
  final String title;
  final String artistOrFolder;
  final String durationLabel;
  final String sizeLabel;
  final LocalMediaFormat format;
  final String? localPath;
  final String posterTag;
  final bool isRecent;

  const LocalMediaTrack({
    required this.id,
    required this.title,
    required this.artistOrFolder,
    required this.durationLabel,
    required this.sizeLabel,
    required this.format,
    this.localPath,
    this.posterTag = 'PULSE',
    this.isRecent = false,
  });

  String get formatBadge => format == LocalMediaFormat.mp4 ? 'MP4' : 'MP3';
}

class MusicTrackTile extends StatelessWidget {
  final LocalMediaTrack track;
  final bool isPlaying;
  final bool isMissingFile;
  final VoidCallback onTap;
  final VoidCallback? onMoreTap;

  const MusicTrackTile({
    super.key,
    required this.track,
    required this.isPlaying,
    required this.onTap,
    this.isMissingFile = false,
    this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isVideo = track.format == LocalMediaFormat.mp4;

    return LiquidGlassCard(
      useBlur: false,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      borderRadius: 20,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isMissingFile
                  ? scheme.errorContainer
                  : isPlaying
                      ? scheme.primary
                      : scheme.surfaceContainerHighest.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              isMissingFile
                  ? Icons.broken_image_outlined
                  : isPlaying
                      ? Icons.graphic_eq_rounded
                      : isVideo
                          ? Icons.movie_creation_outlined
                          : Icons.music_note_rounded,
              color: isMissingFile
                  ? scheme.onErrorContainer
                  : isPlaying
                      ? scheme.onPrimary
                      : scheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        track.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isVideo
                            ? scheme.tertiaryContainer
                            : scheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        track.formatBadge,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: isVideo
                              ? scheme.onTertiaryContainer
                              : scheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  isMissingFile
                      ? 'File moved or unavailable • Tap to rescan'
                      : '${track.artistOrFolder} • ${track.sizeLabel}',
                  style: TextStyle(
                    fontSize: 12,
                    color: isMissingFile
                        ? scheme.error
                        : scheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            track.durationLabel,
            style: TextStyle(
              fontSize: 12,
              color: scheme.onSurfaceVariant,
            ),
          ),
          if (onMoreTap != null) ...[
            const SizedBox(width: 4),
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: onMoreTap,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  Icons.more_vert_rounded,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
