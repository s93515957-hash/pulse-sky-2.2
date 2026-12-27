import 'package:flutter/material.dart';
import '../theme/liquid_glass_theme.dart';

enum BadmoshMood {
  idle,
  running,
  chatting,
  vibing,
}

class BadmoshMascotCard extends StatelessWidget {
  final BadmoshMood mood;
  final String statusNote;
  final VoidCallback? onTap;

  const BadmoshMascotCard({
    super.key,
    this.mood = BadmoshMood.idle,
    this.statusNote = 'Ready for ONE WORLD. EVERY CONNECTION.',
    this.onTap,
  });

  String get _moodLabel {
    switch (mood) {
      case BadmoshMood.running:
        return 'Pace Mode';
      case BadmoshMood.chatting:
        return 'Ping Ready';
      case BadmoshMood.vibing:
        return 'Beat Sync';
      case BadmoshMood.idle:
        return 'Glass Watch';
    }
  }

  IconData get _moodIcon {
    switch (mood) {
      case BadmoshMood.running:
        return Icons.bolt_rounded;
      case BadmoshMood.chatting:
        return Icons.forum_rounded;
      case BadmoshMood.vibing:
        return Icons.graphic_eq_rounded;
      case BadmoshMood.idle:
        return Icons.pets_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(LiquidGlassTokens.cardRadius),
      onTap: onTap,
      child: LiquidGlassSurface(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    LiquidGlassTokens.badmoshAmber,
                    LiquidGlassTokens.pulseViolet,
                  ],
                ),
                border: Border.all(
                  color: LiquidGlassTokens.skyCyan.withValues(alpha: 0.7),
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.pets_rounded,
                size: 32,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'BADMOSH',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: LiquidGlassTokens.badmoshAmber
                              .withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                            LiquidGlassTokens.capsuleRadius,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _moodIcon,
                              size: 13,
                              color: LiquidGlassTokens.badmoshAmber,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _moodLabel,
                              style: textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Abyssinian-Bengal Mascot · $statusNote',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}
