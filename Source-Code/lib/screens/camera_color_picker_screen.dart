import 'dart:async';
import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/saved_item.dart';
import '../services/camera_color_sampler.dart';
import '../services/collection_controller.dart';
import '../services/color_identification.dart';
import '../widgets/gradient_button.dart';
import '../widgets/pigment_detail_sheet.dart';
import '../widgets/voice_color_sheet.dart';

class CameraColorPickerScreen extends StatefulWidget {
  const CameraColorPickerScreen({super.key, required this.controller});

  final CollectionController controller;

  @override
  State<CameraColorPickerScreen> createState() =>
      _CameraColorPickerScreenState();
}

class _CameraColorPickerScreenState extends State<CameraColorPickerScreen> {
  List<CameraDescription> _cameras = const [];
  CameraController? _cameraController;
  ColorMatch? _match;
  Offset? _samplePoint;
  String? _error;
  bool _isReady = false;
  bool _frozen = false;
  int _cameraIndex = 0;
  DateTime _lastSample = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    unawaited(_startCamera());
  }

  Future<void> _startCamera() async {
    setState(() {
      _isReady = false;
      _error = null;
      _match = null;
      _samplePoint = null;
    });

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (!mounted) return;
        setState(() => _error = 'No camera found on this device.');
        return;
      }
      final backIndex = cameras.indexWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
      );
      _cameras = cameras;
      _cameraIndex = backIndex >= 0 ? backIndex : 0;
      await _attachCamera(_cameras[_cameraIndex]);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Could not access the camera: $e');
    }
  }

  Future<void> _attachCamera(CameraDescription description) async {
    await _cameraController?.dispose();
    final controller = CameraController(
      description,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: defaultTargetPlatform == TargetPlatform.android
          ? ImageFormatGroup.yuv420
          : ImageFormatGroup.bgra8888,
    );
    _cameraController = controller;

    try {
      await controller.initialize();
      if (!mounted) return;
      setState(() {
        _isReady = true;
        _frozen = false;
      });
      await controller.startImageStream(_onCameraFrame);
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(() => _error = e.description ?? 'Camera permission was denied.');
    }
  }

  void _onCameraFrame(CameraImage image) {
    if (_frozen || !mounted) return;
    final now = DateTime.now();
    if (now.difference(_lastSample) < const Duration(milliseconds: 110)) return;
    _lastSample = now;

    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    final normalized = _samplePoint == null
        ? (nx: 0.5, ny: 0.5)
        : _mapPreviewPoint(
            _samplePoint!,
            controller.value.previewSize,
            _previewQuarterTurns(controller),
          );

    final color = CameraColorSampler.sample(
      image,
      nx: normalized.nx,
      ny: normalized.ny,
    );
    if (color == null || !mounted) return;

    final match = identifyColor(color);
    if (!mounted) return;
    setState(() => _match = match);
  }

  ({double nx, double ny}) _mapPreviewPoint(
    Offset point,
    Size? previewSize,
    int quarterTurns,
  ) {
    final width = previewSize?.width ?? 1;
    final height = previewSize?.height ?? 1;
    final nx = (point.dx / width).clamp(0.0, 1.0);
    final ny = (point.dy / height).clamp(0.0, 1.0);
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return (nx: nx, ny: ny);
    }
    return switch (quarterTurns) {
      1 => (nx: ny, ny: 1 - nx),
      2 => (nx: 1 - nx, ny: 1 - ny),
      3 => (nx: 1 - ny, ny: nx),
      _ => (nx: nx, ny: ny),
    };
  }

  int _previewQuarterTurns(CameraController controller) {
    final orientation = controller.value.deviceOrientation;
    return switch (orientation) {
      DeviceOrientation.landscapeRight => 1,
      DeviceOrientation.portraitDown => 2,
      DeviceOrientation.landscapeLeft => 3,
      _ => 0,
    };
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    final next = (_cameraIndex + 1) % _cameras.length;
    setState(() => _cameraIndex = next);
    await _attachCamera(_cameras[next]);
  }

  void _toggleFreeze() {
    setState(() {
      _frozen = !_frozen;
      _lastSample = DateTime.fromMillisecondsSinceEpoch(0);
    });
  }

  Future<void> _copyHex(ColorMatch match) async {
    await Clipboard.setData(ClipboardData(text: match.hexCode));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Copied ${match.hexCode}')));
  }

  @override
  void dispose() {
    _frozen = true;
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _cameraController;
    return Scaffold(
      backgroundColor: const Color(0xFF0D0B0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0B0A),
        foregroundColor: Colors.white,
        title: const Text('Live Color Picker'),
        actions: [
          IconButton(
            tooltip: 'Ask about this color (voice)',
            onPressed: () => VoiceColorSheet.show(
              context,
              currentColor: _match?.color,
              currentMatch: _match,
            ),
            icon: const Icon(Icons.mic_none_outlined),
          ),
          if (_cameras.length > 1)
            IconButton(
              tooltip: 'Switch camera',
              onPressed: _switchCamera,
              icon: const Icon(Icons.cameraswitch_outlined),
            ),
        ],
      ),
      body: _error != null
          ? _ErrorView(message: _error!, onRetry: _startCamera)
          : !_isReady || controller == null
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text(
                        'Starting camera…',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                )
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    Center(
                      child: CameraPreview(
                        controller,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Stack(
                              fit: StackFit.expand,
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTapDown: (details) {
                                    final local = details.localPosition;
                                    final width = constraints.maxWidth;
                                    final height = constraints.maxHeight;
                                    if (width <= 0 || height <= 0) return;
                                    setState(() {
                                      _samplePoint = Offset(
                                        (local.dx / width).clamp(0.0, 1.0),
                                        (local.dy / height).clamp(0.0, 1.0),
                                      );
                                      _frozen = false;
                                      _lastSample =
                                          DateTime.fromMillisecondsSinceEpoch(0);
                                    });
                                  },
                                  child: const ColoredBox(
                                    color: Colors.transparent,
                                  ),
                                ),
                                _ReticleOverlay(
                                  samplePoint: _samplePoint,
                                  frozen: _frozen,
                                  match: _match,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.55),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _frozen
                                ? 'Reading frozen'
                                : 'Point at a color • Tap to sample',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: SafeArea(
                        top: false,
                        child: _DetectionPanel(
                          match: _match,
                          frozen: _frozen,
                          isSaved: _match == null
                              ? false
                              : widget.controller.isSaved(
                                  SavedItemType.pigment,
                                  _match!.pigment.id,
                                ),
                          hasCustomPoint: _samplePoint != null,
                          onToggleFreeze: _toggleFreeze,
                          onResetPoint: () => setState(() {
                            _samplePoint = null;
                            _lastSample =
                                DateTime.fromMillisecondsSinceEpoch(0);
                          }),
                          onCopyHex: _match == null
                              ? null
                              : () => _copyHex(_match!),
                          onPigmentDetails: _match == null
                              ? null
                              : () => showPigmentDetailSheet(
                                  context,
                                  pigment: _match!.pigment,
                                  controller: widget.controller,
                                ),
                          onSavePigment: _match == null
                              ? null
                              : () async {
                                  final saved = await widget.controller
                                      .toggleSaved(
                                        SavedItemType.pigment,
                                        _match!.pigment.id,
                                      );
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        saved
                                            ? 'Saved ${_match!.pigment.name} to Collection'
                                            : 'Removed ${_match!.pigment.name} from Collection',
                                      ),
                                    ),
                                  );
                                },
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}

class _ReticleOverlay extends StatelessWidget {
  const _ReticleOverlay({
    required this.samplePoint,
    required this.frozen,
    required this.match,
  });

  final Offset? samplePoint;
  final bool frozen;
  final ColorMatch? match;

  @override
  Widget build(BuildContext context) {
    final accent = match?.color.withValues(alpha: 0.95) ?? Colors.white;
    return IgnorePointer(
      child: CustomPaint(
        painter: _ReticlePainter(
          point: samplePoint,
          accent: accent,
          frozen: frozen,
        ),
      ),
    );
  }
}

class _ReticlePainter extends CustomPainter {
  const _ReticlePainter({
    required this.point,
    required this.accent,
    required this.frozen,
  });

  final Offset? point;
  final Color accent;
  final bool frozen;

  @override
  void paint(Canvas canvas, Size size) {
    final center = point == null
        ? Offset(size.width / 2, size.height / 2)
        : Offset(point!.dx * size.width, point!.dy * size.height);

    final ringPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final radius = 34.0;
    canvas.drawCircle(center, radius, ringPaint);

    final swatchPaint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, radius + 4, swatchPaint);

    final tickPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final angle in [0.0, math.pi / 2, math.pi, 3 * math.pi / 2]) {
      final dx = math.cos(angle);
      final dy = math.sin(angle);
      canvas.drawLine(
        center + Offset(dx * (radius + 10), dy * (radius + 10)),
        center + Offset(dx * (radius + 20), dy * (radius + 20)),
        tickPaint,
      );
    }

    final dotPaint = Paint()..color = accent;
    canvas.drawCircle(center, 4, dotPaint);

    if (frozen) {
      final veil = Paint()..color = Colors.black.withValues(alpha: 0.12);
      canvas.drawRect(Offset.zero & size, veil);
    }
  }

  @override
  bool shouldRepaint(_ReticlePainter oldDelegate) =>
      oldDelegate.point != point ||
      oldDelegate.accent != accent ||
      oldDelegate.frozen != frozen;
}

class _DetectionPanel extends StatelessWidget {
  const _DetectionPanel({
    required this.match,
    required this.frozen,
    required this.isSaved,
    required this.hasCustomPoint,
    required this.onToggleFreeze,
    required this.onResetPoint,
    required this.onCopyHex,
    required this.onPigmentDetails,
    required this.onSavePigment,
  });

  final ColorMatch? match;
  final bool frozen;
  final bool isSaved;
  final bool hasCustomPoint;
  final VoidCallback onToggleFreeze;
  final VoidCallback onResetPoint;
  final VoidCallback? onCopyHex;
  final VoidCallback? onPigmentDetails;
  final VoidCallback? onSavePigment;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = match?.color ?? const Color(0xFF2A2420);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1B18).withValues(alpha: 0.94),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.25),
                    width: 1.5,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      match?.name ?? 'Detecting color…',
                      style: textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    if (match != null) ...[
                      Text(
                        '${match!.hexCode}  •  ${match!.rgbLabel}',
                        style: textTheme.labelMedium?.copyWith(
                          color: const Color(0xFFE8A98C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${match!.matchLabel}  •  ΔE ${match!.deltaE.toStringAsFixed(1)}',
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ] else
                      Text(
                        'Aim the reticle at any surface',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (match != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: match!.pigment.color,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Heritage Match',
                          style: textTheme.labelSmall?.copyWith(
                            color: Colors.white60,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                        Text(
                          match!.pigment.name,
                          style: textTheme.titleSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${match!.pigment.historicalName} • ${match!.pigment.hexCode}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: onPigmentDetails,
                    child: const Text('Details'),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonalIcon(
                onPressed: onToggleFreeze,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.14),
                  foregroundColor: Colors.white,
                ),
                icon: Icon(frozen ? Icons.play_arrow : Icons.pause),
                label: Text(frozen ? 'Resume' : 'Freeze'),
              ),
              if (hasCustomPoint)
                OutlinedButton.icon(
                  onPressed: onResetPoint,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.25),
                    ),
                  ),
                  icon: const Icon(Icons.center_focus_strong),
                  label: const Text('Center'),
                ),
              OutlinedButton.icon(
                onPressed: onCopyHex,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.25)),
                ),
                icon: const Icon(Icons.content_copy),
                label: const Text('Copy HEX'),
              ),
              if (match != null)
                GradientButton.icon(
                  onPressed: onSavePigment,
                  icon: isSaved ? Icons.bookmark : Icons.bookmark_border,
                  label: isSaved ? 'Saved' : 'Save Pigment',
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.no_photography_outlined, size: 56, color: Colors.white70),
            const SizedBox(height: 16),
            Text(
              'Camera unavailable',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
