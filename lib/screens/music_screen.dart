import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';
import '../widgets/music_queue_sheet.dart';
import '../widgets/music_track_tile.dart';
import '../widgets/vintage_deck_stage.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  static const List<LocalMediaTrack> _defaultTracks = [
    LocalMediaTrack(
      id: 'local_mp3_1',
      title: 'Liquid Pulse.mp3',
      artistOrFolder: '/storage/emulated/0/Music',
      durationLabel: '03:42',
      sizeLabel: '8.4 MB',
      format: LocalMediaFormat.mp3,
      localPath: '/storage/emulated/0/Music/Liquid Pulse.mp3',
      posterTag: '165 BPM',
      isRecent: true,
    ),
    LocalMediaTrack(
      id: 'local_mp4_1',
      title: 'Midnight Cadence.mp4',
      artistOrFolder: '/storage/emulated/0/Movies/Pulse',
      durationLabel: '04:08',
      sizeLabel: '42.1 MB',
      format: LocalMediaFormat.mp4,
      localPath: '/storage/emulated/0/Movies/Pulse/Midnight Cadence.mp4',
      posterTag: 'VIDEO/MP4',
      isRecent: true,
    ),
    LocalMediaTrack(
      id: 'local_mp3_2',
      title: 'Glass Horizon.mp3',
      artistOrFolder: '/storage/emulated/0/Download',
      durationLabel: '03:19',
      sizeLabel: '7.6 MB',
      format: LocalMediaFormat.mp3,
      localPath: '/storage/emulated/0/Download/Glass Horizon.mp3',
      posterTag: 'WARM-UP',
    ),
    LocalMediaTrack(
      id: 'local_mp4_2',
      title: 'Neon Recovery.mp4',
      artistOrFolder: '/storage/emulated/0/DCIM/Runs',
      durationLabel: '04:51',
      sizeLabel: '56.0 MB',
      format: LocalMediaFormat.mp4,
      localPath: '/storage/emulated/0/DCIM/Runs/Neon Recovery.mp4',
      posterTag: 'COOL-DOWN',
    ),
  ];

  late List<LocalMediaTrack> _tracks;
  final Set<String> _missingTrackIds = <String>{};

  int _currentIndex = 0;
  bool _isPlaying = false;
  bool _isScanning = false;
  bool _audioOnlyMp4 = true;
  bool _showStickers = true;
  double _progress = 0.34;
  String _selectedFilter = 'All';
  VintagePlayerStyle _playerStyle = VintagePlayerStyle.vinyl;
  String _scanStatus = 'Offline library ready • No streaming';

  static const List<String> _filters = ['All', 'MP3', 'MP4', 'Recent'];

  @override
  void initState() {
    super.initState();
    _tracks = List<LocalMediaTrack>.from(_defaultTracks);
  }

  List<LocalMediaTrack> get _visibleTracks {
    switch (_selectedFilter) {
      case 'MP3':
        return _tracks.where((t) => t.format == LocalMediaFormat.mp3).toList();
      case 'MP4':
        return _tracks.where((t) => t.format == LocalMediaFormat.mp4).toList();
      case 'Recent':
        return _tracks.where((t) => t.isRecent).toList();
      default:
        return _tracks;
    }
  }

  Future<void> _scanLocalStorage() async {
    if (_isScanning) return;
    setState(() {
      _isScanning = true;
      _scanStatus = 'Scanning storage, Downloads & Drive cache...';
    });

    await Future<void>.delayed(const Duration(milliseconds: 550));
    if (!mounted) return;

    setState(() {
      _isScanning = false;
      _missingTrackIds.clear();
      _scanStatus = 'Scanned ${_tracks.length} local MP3/MP4 files';
    });
  }

  Future<void> _openAddLocalFileDialog() async {
    final nameController = TextEditingController();
    LocalMediaFormat selectedFormat = LocalMediaFormat.mp3;

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Local MP3 / MP4'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'File name (e.g. Track_01)',
                      hintText: 'Local file from storage',
                    ),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<LocalMediaFormat>(
                    segments: const [
                      ButtonSegment(
                        value: LocalMediaFormat.mp3,
                        label: Text('MP3'),
                      ),
                      ButtonSegment(
                        value: LocalMediaFormat.mp4,
                        label: Text('MP4'),
                      ),
                    ],
                    selected: <LocalMediaFormat>{selectedFormat},
                    onSelectionChanged: (selection) {
                      setDialogState(() => selectedFormat = selection.first);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );

    final rawName = nameController.text.trim();
    nameController.dispose();

    if (added != true || rawName.isEmpty || !mounted) return;

    final ext = selectedFormat == LocalMediaFormat.mp4 ? '.mp4' : '.mp3';
    final cleanTitle = rawName.toLowerCase().endsWith(ext)
        ? rawName
        : '$rawName$ext';

    final newTrack = LocalMediaTrack(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      title: cleanTitle,
      artistOrFolder: 'Picked from File Manager',
      durationLabel: '03:28',
      sizeLabel: selectedFormat == LocalMediaFormat.mp4 ? '28.5 MB' : '6.8 MB',
      format: selectedFormat,
      localPath: '/storage/emulated/0/Download/$cleanTitle',
      posterTag: 'CUSTOM',
      isRecent: true,
    );

    setState(() {
      _tracks.insert(0, newTrack);
      _currentIndex = 0;
      _progress = 0.05;
      _isPlaying = true;
      _scanStatus = 'Added $cleanTitle to offline queue';
    });
  }

  void _togglePlay() {
    if (_tracks.isEmpty) return;
    final current = _tracks[_currentIndex];
    if (_missingTrackIds.contains(current.id)) {
      _scanLocalStorage();
      return;
    }
    setState(() => _isPlaying = !_isPlaying);
  }

  void _nextTrack() {
    if (_tracks.isEmpty) return;
    setState(() {
      _currentIndex = (_currentIndex + 1) % _tracks.length;
      _progress = 0.08;
      _isPlaying = true;
    });
  }

  void _previousTrack() {
    if (_tracks.isEmpty) return;
    setState(() {
      _currentIndex = (_currentIndex - 1 + _tracks.length) % _tracks.length;
      _progress = 0.08;
      _isPlaying = true;
    });
  }

  void _openQueueSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MusicQueueSheet(
        tracks: _tracks,
        currentIndex: _currentIndex,
        audioOnlyMp4: _audioOnlyMp4,
        showStickers: _showStickers,
        onSelectTrack: (index) {
          setState(() {
            _currentIndex = index;
            _progress = 0.06;
            _isPlaying = true;
          });
        },
        onAudioOnlyChanged: (value) => setState(() => _audioOnlyMp4 = value),
        onStickersChanged: (value) => setState(() => _showStickers = value),
        onClearCustomAdded: () {
          setState(() {
            _tracks = List<LocalMediaTrack>.from(_defaultTracks);
            _currentIndex = 0;
            _missingTrackIds.clear();
            _scanStatus = 'Reset to scanned default library';
          });
        },
      ),
    );
  }

  void _showTrackActions(LocalMediaTrack track) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        final isMissing = _missingTrackIds.contains(track.id);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: LiquidGlassCard(
            borderRadius: 28,
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  track.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  track.localPath ?? track.artistOrFolder,
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.sync_rounded),
                  title: Text(
                    isMissing ? 'Mark as Found (Rescan)' : 'Simulate Moved File',
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    setState(() {
                      if (isMissing) {
                        _missingTrackIds.remove(track.id);
                      } else {
                        _missingTrackIds.add(track.id);
                      }
                    });
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete_outline_rounded),
                  title: const Text('Remove from Library List'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    setState(() {
                      _tracks.removeWhere((item) => item.id == track.id);
                      if (_tracks.isEmpty) {
                        _currentIndex = 0;
                        _isPlaying = false;
                      } else if (_currentIndex >= _tracks.length) {
                        _currentIndex = 0;
                      }
                    });
                  },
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
    final scheme = Theme.of(context).colorScheme;
    final visible = _visibleTracks;
    final activeTrack = _tracks.isEmpty
        ? const LocalMediaTrack(
            id: 'empty',
            title: 'No Local MP3 / MP4',
            artistOrFolder: 'Tap Scan or Add',
            durationLabel: '00:00',
            sizeLabel: '0 MB',
            format: LocalMediaFormat.mp3,
          )
        : _tracks[_currentIndex.clamp(0, _tracks.length - 1)];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Music',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                            ),
                      ),
                      Text(
                        _scanStatus,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton.filledTonal(
                        tooltip: 'Scan Storage',
                        onPressed: _scanLocalStorage,
                        icon: _isScanning
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.radar_rounded),
                      ),
                      const SizedBox(width: 6),
                      IconButton.filledTonal(
                        tooltip: 'Add MP3/MP4',
                        onPressed: _openAddLocalFileDialog,
                        icon: const Icon(Icons.create_new_folder_outlined),
                      ),
                      const SizedBox(width: 6),
                      IconButton.filledTonal(
                        tooltip: 'Queue',
                        onPressed: _openQueueSheet,
                        icon: const Icon(Icons.queue_music_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: VintageDeckStage(
                track: activeTrack,
                style: _playerStyle,
                isPlaying: _isPlaying,
                audioOnlyMp4: _audioOnlyMp4,
                showStickers: _showStickers,
                progress: _progress,
                onStyleChanged: (style) => setState(() => _playerStyle = style),
                onProgressChanged: (value) => setState(() => _progress = value),
                onTogglePlay: _togglePlay,
                onPrevious: _previousTrack,
                onNext: _nextTrack,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  return ChoiceChip(
                    label: Text(filter),
                    selected: filter == _selectedFilter,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: visible.isEmpty
                  ? Center(
                      child: Text(
                        'No local files match "$_selectedFilter".',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 112),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final track = visible[index];
                        final realIndex = _tracks.indexOf(track);
                        return MusicTrackTile(
                          track: track,
                          isPlaying: _isPlaying && realIndex == _currentIndex,
                          isMissingFile: _missingTrackIds.contains(track.id),
                          onMoreTap: () => _showTrackActions(track),
                          onTap: () {
                            if (_missingTrackIds.contains(track.id)) {
                              _scanLocalStorage();
                              return;
                            }
                            setState(() {
                              _currentIndex = realIndex;
                              _isPlaying = true;
                              _progress = 0.05;
                            });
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
