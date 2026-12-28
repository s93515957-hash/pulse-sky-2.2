import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/liquid_glass_card.dart';
import 'run_submit_screen.dart';

class RunSessionResult {
  final String title;
  final double distanceKm;
  final double targetKm;
  final Duration elapsed;
  final String mapStyle;
  final int photoCount;

  const RunSessionResult({
    required this.title,
    required this.distanceKm,
    required this.targetKm,
    required this.elapsed,
    required this.mapStyle,
    required this.photoCount,
  });
}

class LiveRunScreen extends StatefulWidget {
  final String activityType;
  final double targetKm;

  const LiveRunScreen({
    super.key,
    required this.activityType,
    required this.targetKm,
  });

  @override
  State<LiveRunScreen> createState() => _LiveRunScreenState();
}

class _LiveRunScreenState extends State<LiveRunScreen> {
  Timer? _timer;
  bool _isRunning = true;
  bool _isRecording = true;
  Duration _elapsed = Duration.zero;
  double _distanceKm = 0.0;
  double _speedKmh = 9.8;
  final List<Offset> _markers = <Offset>[
    const Offset(0.22, 0.72),
    const Offset(0.46, 0.45),
    const Offset(0.74, 0.30),
  ];

  @override
  void initState() {
    super.initState();
    _startTicker();
  }

  void _startTicker() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_isRunning || !mounted) return;
      setState(() {
        _elapsed += const Duration(seconds: 1);
        if (_isRecording) {
          _distanceKm += _speedKmh / 3600.0;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = (d.inMinutes % 60).toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  String get _paceText {
    if (_distanceKm <= 0.05) return '05:45 /km';
    final totalMin = _elapsed.inSeconds / 60.0;
    final pace = totalMin / _distanceKm;
    final mins = pace.floor().toString().padLeft(2, '0');
    final secs = ((pace - pace.floor()) * 60).round().toString().padLeft(2, '0');
    return '$mins:$secs /km';
  }

  Future<void> _finishRun() async {
    setState(() => _isRunning = false);
    final submitted = await Navigator.of(context).push<RunSessionResult>(
      MaterialPageRoute<RunSessionResult>(
        builder: (_) => RunSubmitScreen(
          activityType: widget.activityType,
          distanceKm: _distanceKm < 0.2 ? 1.8 : _distanceKm,
          targetKm: widget.targetKm,
          elapsed: _elapsed == Duration.zero
              ? const Duration(minutes: 12, seconds: 30)
              : _elapsed,
        ),
      ),
    );
    if (!mounted) return;
    if (submitted != null) {
      Navigator.of(context).pop(submitted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final avgTime = Duration(
      seconds: (_elapsed.inSeconds / (_distanceKm < 0.4 ? 1 : _distanceKm)).round(),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Live ${widget.activityType}'),
        actions: [
          IconButton(
            onPressed: () => setState(() => _isRecording = !_isRecording),
            icon: Icon(
              _isRecording ? Icons.fiber_manual_record : Icons.stop_circle_outlined,
              color: _isRecording ? Colors.redAccent : null,
            ),
            tooltip: 'Toggle Record',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LiquidGlassCard(
            borderRadius: 24,
            padding: const EdgeInsets.all(12),
            child: GestureDetector(
              onTapDown: (details) {
                final box = context.findRenderObject() as RenderBox?;
                if (box == null) return;
                setState(() {
                  _markers.add(const Offset(0.62, 0.56));
                });
              },
              child: Container(
                height: 210,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: scheme.surfaceContainerHighest,
                ),
                child: CustomPaint(
                  painter: _RouteArrowPainter(
                    points: _markers,
                    color: scheme.primary,
                  ),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: LiquidCapsuleChip(
                        label: 'GPS Active • Arrows: ${_markers.length}',
                        selected: true,
                        onTap: () => setState(() {
                          _markers.add(const Offset(0.82, 0.24));
                        }),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.75,
            children: [
              _MetricTile(label: 'Distance', value: '${_distanceKm.toStringAsFixed(2)} km'),
              _MetricTile(label: 'Current Time', value: _formatDuration(_elapsed)),
              _MetricTile(label: 'Pace', value: _paceText),
              _MetricTile(label: 'Avg Time / km', value: _formatDuration(avgTime)),
              _MetricTile(label: 'Speed', value: '${_speedKmh.toStringAsFixed(1)} km/h'),
              _MetricTile(
                label: 'Record Status',
                value: _isRecording ? 'REC ON' : 'PAUSED',
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _isRunning = !_isRunning),
                  icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                  label: Text(_isRunning ? 'Pause' : 'Resume'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() {
                    _elapsed = Duration.zero;
                    _distanceKm = 0.0;
                    _speedKmh += 0.4;
                    _isRunning = true;
                  }),
                  icon: const Icon(Icons.replay),
                  label: const Text('Resmash'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _finishRun,
              icon: const Icon(Icons.flag_rounded),
              label: const Text('Finish & Submit'),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;

  const _MetricTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LiquidGlassCard(
      useBlur: false,
      borderRadius: 18,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteArrowPainter extends CustomPainter {
  final List<Offset> points;
  final Color color;

  const _RouteArrowPainter({required this.points, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final p = Offset(points[i].dx * size.width, points[i].dy * size.height);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawCircle(p, 5, Paint()..color = color);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _RouteArrowPainter oldDelegate) => true;
}
