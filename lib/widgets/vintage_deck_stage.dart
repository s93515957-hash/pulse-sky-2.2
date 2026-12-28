import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'liquid_glass_card.dart';
import 'music_track_tile.dart';

enum VintagePlayerStyle { glass, cassette, vinyl, walkman }

class VintageDeckStage extends StatefulWidget {
  final LocalMediaTrack track;
  final VintagePlayerStyle style;
  final bool isPlaying;
  final bool audioOnlyMp4;
  final bool showStickers;
  final double progress;
  final ValueChanged<VintagePlayerStyle> onStyleChanged;
  final ValueChanged<double> onProgressChanged;
  final VoidCallback onTogglePlay;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const VintageDeckStage({
    super.key,
    required this.track,
    required this.style,
    required this.isPlaying,
    required this.audioOnlyMp4,
    required this.showStickers,
    required this.progress,
    required this.onStyleChanged,
    required this.onProgressChanged,
    required this.onTogglePlay,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  State<VintageDeckStage> createState() => _VintageDeckStageState();
}

class _VintageDeckStageState extends State<VintageDeckStage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spinController;

  @override
  void initState() {
    super.initState();
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );
    if (widget.isPlaying) {
      _spinController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant VintageDeckStage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !_spinController.isAnimating) {
      _spinController.repeat();
    } else if (!widget.isPlaying && _spinController.isAnimating) {
      _spinController.stop();
    }
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return LiquidGlassCard(
      borderRadius: 28,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: VintagePlayerStyle.values.map((item) {
                final selected = item == widget.style;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(_styleLabel(item)),
                    selected: selected,
                    onSelected: (_) => widget.onStyleChanged(item),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          AnimatedBuilder(
            animation: _spinController,
            builder: (context, _) {
              final angle = _spinController.value * 2 * math.pi;
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 360),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.96, end: 1.0).animate(anim),
                    child: child,
                  ),
                ),
                child: KeyedSubtree(
                  key: ValueKey('${widget.track.id}_${widget.style.name}'),
                  child: _buildDeckBody(scheme, angle),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.track.title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${widget.track.artistOrFolder} • ${widget.track.formatBadge}'
                      '${widget.track.format == LocalMediaFormat.mp4 && widget.audioOnlyMp4 ? ' (Audio Mode)' : ''}',
                      style: TextStyle(
                        fontSize: 12,
                        color: scheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Text(
                widget.track.durationLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: scheme.primary,
                ),
              ),
            ],
          ),
          Slider(
            value: widget.progress.clamp(0.0, 1.0),
            onChanged: widget.onProgressChanged,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: widget.onPrevious,
                icon: const Icon(Icons.skip_previous_rounded, size: 30),
              ),
              FilledButton.icon(
                onPressed: widget.onTogglePlay,
                icon: Icon(
                  widget.isPlaying
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                ),
                label: Text(widget.isPlaying ? 'Pause' : 'Play'),
              ),
              IconButton(
                onPressed: widget.onNext,
                icon: const Icon(Icons.skip_next_rounded, size: 30),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeckBody(ColorScheme scheme, double angle) {
    final dreamGlow = 0.22 + 0.08 * math.sin(angle);

    return Container(
      height: 176,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primary.withValues(alpha: dreamGlow),
            scheme.tertiary.withValues(alpha: 0.20),
            scheme.surfaceContainerHighest.withValues(alpha: 0.72),
          ],
        ),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Stack(
        children: [
          Center(child: _buildStyleVisual(scheme, angle)),
          if (widget.showStickers) ...[
            Positioned(
              top: 10,
              left: 10,
              child: _StickerBadge(text: 'BADMOSH', color: scheme.primary),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: _StickerBadge(
                text: 'LOCAL ${widget.track.formatBadge}',
                color: scheme.secondary,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStyleVisual(ColorScheme scheme, double angle) {
    switch (widget.style) {
      case VintagePlayerStyle.vinyl:
        return Transform.rotate(
          angle: angle,
          child: Container(
            width: 126,
            height: 126,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black87,
              border: Border.all(color: scheme.primary.withValues(alpha: 0.6), width: 3),
            ),
            child: Center(
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: scheme.primaryContainer,
                ),
                child: Icon(Icons.music_note_rounded, color: scheme.onPrimaryContainer),
              ),
            ),
          ),
        );
      case VintagePlayerStyle.cassette:
        return Container(
          width: 240,
          height: 112,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: scheme.surface.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: scheme.outline.withValues(alpha: 0.4)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _ReelCircle(angle: angle, color: scheme.primary),
              Text(
                widget.track.posterTag,
                style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
              ),
              _ReelCircle(angle: angle, color: scheme.primary),
            ],
          ),
        );
      case VintagePlayerStyle.walkman:
        return Container(
          width: 220,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF14211B),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.45)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'OFFLINE DECK • MP3/MP4',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Colors.greenAccent,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${(widget.progress * 100).round()}%  |  ${widget.track.durationLabel}',
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      case VintagePlayerStyle.glass:
        return Container(
          width: 114,
          height: 114,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            color: scheme.primaryContainer.withValues(alpha: 0.55),
          ),
          child: Icon(
            widget.track.format == LocalMediaFormat.mp4
                ? Icons.smart_display_rounded
                : Icons.album_rounded,
            size: 56,
            color: scheme.onPrimaryContainer,
          ),
        );
    }
  }

  String _styleLabel(VintagePlayerStyle style) {
    switch (style) {
      case VintagePlayerStyle.glass:
        return 'Glass';
      case VintagePlayerStyle.cassette:
        return 'Cassette';
      case VintagePlayerStyle.vinyl:
        return 'Vinyl';
      case VintagePlayerStyle.walkman:
        return 'Walkman';
    }
  }
}

class _ReelCircle extends StatelessWidget {
  final double angle;
  final Color color;

  const _ReelCircle({required this.angle, required this.color});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 3),
        ),
        child: Center(
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
        ),
      ),
    );
  }
}

class _StickerBadge extends StatelessWidget {
  final String text;
  final Color color;

  const _StickerBadge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.06,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
