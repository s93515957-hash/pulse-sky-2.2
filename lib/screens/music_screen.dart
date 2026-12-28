import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

class _MusicTrack {
  final String id;
  final String title;
  final String artist;
  final String mood;
  final String quality;
  final Duration duration;
  final Color accent;
  final List<String> lyrics;

  const _MusicTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.mood,
    required this.quality,
    required this.duration,
    required this.accent,
    required this.lyrics,
  });
}

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen>
    with SingleTickerProviderStateMixin {
  static const List<String> _moods = <String>[
    'All',
    'Late night',
    'Focus',
    'Warm up',
    'Rainy day',
  ];

  static const List<_MusicTrack> _catalog = <_MusicTrack>[
    _MusicTrack(
      id: 't1',
      title: 'Glasshouse',
      artist: 'Kai Ortega',
      mood: 'Late night',
      quality: 'Lossless • 24-bit',
      duration: Duration(minutes: 4, seconds: 54),
      accent: Color(0xFFE06D3B),
      lyrics: <String>[
        'We were glass, we were gold',
        'Now the static is all I hold',
        'Turn it up, let it echo through the room',
      ],
    ),
    _MusicTrack(
      id: 't2',
      title: 'Pulse Horizon',
      artist: 'PULSE SKY Deck',
      mood: 'Focus',
      quality: 'Lossless • 24-bit',
      duration: Duration(minutes: 3, seconds: 14),
      accent: Color(0xFF34D399),
      lyrics: <String>[
        'Steady cadence on the open road',
        'Light on the heels, zero weight to hold',
        'One world, every connection clear',
      ],
    ),
    _MusicTrack(
      id: 't3',
      title: 'Afterglow',
      artist: 'Mira Sol',
      mood: 'Rainy day',
      quality: 'Spatial • Hi-Res',
      duration: Duration(minutes: 3, seconds: 46),
      accent: Color(0xFF8B5CF6),
      lyrics: <String>[
        'Neon reflections on wet glass',
        'Slowing the clock as the minutes pass',
        'Stay in the hum till dawn',
      ],
    ),
    _MusicTrack(
      id: 't4',
      title: 'BADMOSH Stride',
      artist: 'satyam_pulse_01',
      mood: 'Warm up',
      quality: 'Lossless • 24-bit',
      duration: Duration(minutes: 2, seconds: 52),
      accent: Color(0xFF38BDF8),
      lyrics: <String>[
        'First kilometer warm, lock the pace',
        'Clean glass frames in a quiet space',
        'Ready for the next lap',
      ],
    ),
  ];

  late final AnimationController _waveController;
  final TextEditingController _searchController = TextEditingController();

  String _selectedMood = 'All';
  String _searchQuery = '';
  int _currentIndex = 0;
  bool _isPlaying = false;
  bool _shuffle = false;
  bool _repeatOne = false;
  double _progress = 0.24;
  final Set<String> _likedIds = <String>{'t1'};

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _waveController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<_MusicTrack> get _filteredTracks {
    return _catalog.where((track) {
      final matchesMood = _selectedMood == 'All' || track.mood == _selectedMood;
      final matchesQuery = _searchQuery.isEmpty ||
          track.title.toLowerCase().contains(_searchQuery) ||
          track.artist.toLowerCase().contains(_searchQuery);
      return matchesMood && matchesQuery;
    }).toList();
  }

  _MusicTrack get _currentTrack => _catalog[_currentIndex];

  String _formatClock(Duration d) {
    final totalSec = d.inSeconds;
    final mins = (totalSec ~/ 60).toString();
    final secs = (totalSec % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
  }

  void _selectTrack(_MusicTrack track) {
    final idx = _catalog.indexWhere((t) => t.id == track.id);
    if (idx == -1) return;
    setState(() {
      _currentIndex = idx;
      _progress = 0.08;
      _isPlaying = true;
    });
  }

  void _skipNext() {
    if (_catalog.isEmpty) return;
    setState(() {
      if (_shuffle && _catalog.length > 1) {
        _currentIndex = (_currentIndex + 2) % _catalog.length;
      } else {
        _currentIndex = (_currentIndex + 1) % _catalog.length;
      }
      _progress = 0.0;
      _isPlaying = true;
    });
  }

  void _skipPrevious() {
    if (_catalog.isEmpty) return;
    setState(() {
      _currentIndex = (_currentIndex - 1 + _catalog.length) % _catalog.length;
      _progress = 0.0;
      _isPlaying = true;
    });
  }

  void _toggleLike(String id) {
    setState(() {
      if (_likedIds.contains(id)) {
        _likedIds.remove(id);
      } else {
        _likedIds.add(id);
      }
    });
  }

  void _openLyricsSheet(_MusicTrack track) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: const Color(0xFF121417),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  track.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${track.artist} • ${track.quality}',
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
                const SizedBox(height: 16),
                for (final line in track.lyrics)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      line,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.35,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final track = _currentTrack;
    final currentPos = Duration(
      seconds: (track.duration.inSeconds * _progress).round(),
    );
    final isLiked = _likedIds.contains(track.id);
    final visibleQueue = _filteredTracks;

    return Scaffold(
      backgroundColor: const Color(0xFF090B0E),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.0, -0.55),
                    radius: 1.15,
                    colors: <Color>[
                      track.accent.withValues(alpha: 0.34),
                      const Color(0xFF090B0E),
                    ],
                  ),
                ),
              ),
            ),
            ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 120),
              children: [
                _buildHeader(track),
                const SizedBox(height: 14),
                _buildSearchField(),
                const SizedBox(height: 12),
                _buildMoodStrip(),
                const SizedBox(height: 16),
                _buildFrostedPlayer(track, currentPos, isLiked),
                const SizedBox(height: 20),
                _buildQueueSection(visibleQueue, track),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(_MusicTrack track) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'PULSE MUSIC',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
              ),
            ),
            Text(
              track.quality,
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 12,
                fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        OutlinedButton.icon(
          onPressed: () => _openLyricsSheet(track),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Colors.white24),
          ),
          icon: const Icon(Icons.lyrics_outlined, size: 18),
          label: const Text('Lyrics'),
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Search tracks, artists, moods...',
        hintStyle: const TextStyle(color: Colors.white54),
        prefixIcon: const Icon(Icons.search_rounded, color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.08),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildMoodStrip() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _moods.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final mood = _moods[index];
          final active = mood == _selectedMood;
          return ChoiceChip(
            label: Text(mood),
            selected: active,
            onSelected: (_) => setState(() => _selectedMood = mood),
            selectedColor: const Color(0xFF34D399).withValues(alpha: 0.24),
            backgroundColor: Colors.white.withValues(alpha: 0.07),
            labelStyle: TextStyle(
              color: active ? const Color(0xFF6EE7B7) : Colors.white70,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
              side: BorderSide(
                color: active ? const Color(0xFF34D399) : Colors.white12,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFrostedPlayer(
    _MusicTrack track,
    Duration currentPos,
    bool isLiked,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[
                      track.accent.withValues(alpha: 0.85),
                      const Color(0xFF141820),
                    ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.graphic_eq_rounded,
                      size: 52,
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      track.mood.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white70,
                        letterSpacing: 1.6,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          track.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          track.artist,
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _toggleLike(track.id),
                    icon: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      color: isLiked ? track.accent : Colors.white70,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildWaveform(track.accent),
              Slider(
                value: _progress,
                activeColor: track.accent,
                inactiveColor: Colors.white24,
                onChanged: (v) => setState(() => _progress = v),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatClock(currentPos),
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                      fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(
                    _formatClock(track.duration),
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                      fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () => setState(() => _shuffle = !_shuffle),
                    icon: Icon(
                      Icons.shuffle_rounded,
                      color: _shuffle ? track.accent : Colors.white54,
                    ),
                  ),
                  IconButton(
                    onPressed: _skipPrevious,
                    icon: const Icon(
                      Icons.skip_previous_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  FilledButton(
                    onPressed: _togglePlay,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(16),
                    ),
                    child: Icon(
                      _isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      size: 32,
                    ),
                  ),
                  IconButton(
                    onPressed: _skipNext,
                    icon: const Icon(
                      Icons.skip_next_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => _repeatOne = !_repeatOne),
                    icon: Icon(
                      Icons.repeat_one_rounded,
                      color: _repeatOne ? track.accent : Colors.white54,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWaveform(Color accent) {
    return SizedBox(
      height: 28,
      child: AnimatedBuilder(
        animation: _waveController,
        builder: (context, _) {
          final phase = _isPlaying ? _waveController.value : 0.22;
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List<Widget>.generate(24, (i) {
              final factor = (0.35 + 0.65 * math.sin(i * 0.6 + phase * 5).abs())
                  .clamp(0.25, 1.0);
              return Container(
                width: 4,
                height: 28 * factor,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: _isPlaying ? 0.85 : 0.4),
                  borderRadius: BorderRadius.circular(999),
                ),
              );
            }),
          );
        },
      ),
    );
  }

  Widget _buildQueueSection(List<_MusicTrack> queue, _MusicTrack activeTrack) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Up Next & Queue',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        if (queue.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text(
              'No tracks match this filter.',
              style: TextStyle(color: Colors.white54),
            ),
          )
        else
          for (final item in queue)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(
                  alpha: item.id == activeTrack.id ? 0.14 : 0.06,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: item.id == activeTrack.id
                      ? item.accent.withValues(alpha: 0.7)
                      : Colors.white12,
                ),
              ),
              child: ListTile(
                onTap: () => _selectTrack(item),
                leading: CircleAvatar(
                  backgroundColor: item.accent.withValues(alpha: 0.24),
                  child: Icon(Icons.music_note_rounded, color: item.accent),
                ),
                title: Text(
                  item.title,
                  style: const TextStyle(
                    color: Colors.white,
             
