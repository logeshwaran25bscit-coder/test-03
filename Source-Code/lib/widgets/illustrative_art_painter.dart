import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class IllustrativeArtView extends StatelessWidget {
  const IllustrativeArtView({
    super.key,
    required this.motif,
    required this.palette,
    this.imageAsset,
    this.height = 160,
    this.borderRadius = BorderRadius.zero,
  });

  final String motif;
  final List<Color> palette;
  final String? imageAsset;
  final double height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final content = imageAsset != null
        ? Image.asset(
            imageAsset!,
            height: height,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _painted(),
          )
        : _painted();

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(height: height, width: double.infinity, child: content),
    );
  }

  Widget _painted() {
    return CustomPaint(
      painter: IllustrativeArtPainter(motif: motif, palette: palette),
    );
  }
}

class IllustrativeArtPainter extends CustomPainter {
  const IllustrativeArtPainter({required this.motif, required this.palette});

  final String motif;
  final List<Color> palette;

  Color _at(int idx, Color fallback) =>
      palette.isEmpty ? fallback : palette[idx % palette.length];

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final c0 = _at(0, const Color(0xFF234E8C));
    final c1 = _at(1, const Color(0xFFB5482A));
    final c2 = _at(2, const Color(0xFFC89135));
    final c3 = _at(3, const Color(0xFFEBE4D8));

    switch (motif) {
      case 'fresco':
        canvas.drawRect(rect, Paint()..color = c3);
        final archBg = Paint()..color = c0.withValues(alpha: 0.72);
        final archRect = Rect.fromLTWH(
          size.width * 0.14,
          size.height * 0.14,
          size.width * 0.72,
          size.height * 0.92,
        );
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            archRect,
            topLeft: Radius.circular(size.width * 0.36),
            topRight: Radius.circular(size.width * 0.36),
          ),
          archBg,
        );
        final archStroke = Paint()
          ..color = c1
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6;
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            archRect,
            topLeft: Radius.circular(size.width * 0.36),
            topRight: Radius.circular(size.width * 0.36),
          ),
          archStroke,
        );
        final leafPaint = Paint()..color = c2.withValues(alpha: 0.85);
        for (int i = 0; i < 6; i++) {
          final cx = size.width * (0.24 + i * 0.105);
          final cy = size.height * (0.72 - math.sin(i * 0.7) * 0.24);
          canvas.drawOval(
            Rect.fromCenter(center: Offset(cx, cy), width: 22, height: 11),
            leafPaint,
          );
        }
        break;
      case 'miniature':
        canvas.drawRect(rect, Paint()..color = c0);
        final inner = rect.deflate(size.shortestSide * 0.1);
        canvas.drawRect(inner, Paint()..color = c3);
        canvas.drawRect(
          inner,
          Paint()
            ..color = c2
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
        final center = inner.center;
        final petalPaint = Paint()..color = c1.withValues(alpha: 0.9);
        for (int i = 0; i < 8; i++) {
          final angle = i * math.pi / 4;
          canvas.save();
          canvas.translate(center.dx, center.dy);
          canvas.rotate(angle);
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(0, -size.shortestSide * 0.18),
              width: size.shortestSide * 0.14,
              height: size.shortestSide * 0.26,
            ),
            petalPaint,
          );
          canvas.restore();
        }
        canvas.drawCircle(center, size.shortestSide * 0.1, Paint()..color = c2);
        break;
      case 'woodblock':
        canvas.drawRect(rect, Paint()..color = c3);
        for (int row = 0; row < 4; row++) {
          final path = Path();
          final baseY = size.height * (0.38 + row * 0.17);
          path.moveTo(0, baseY);
          for (double x = 0; x <= size.width; x += 24) {
            final wave = math.sin((x / size.width) * math.pi * 3 + row * 1.1) * 10;
            path.lineTo(x, baseY + wave);
          }
          path.lineTo(size.width, size.height);
          path.lineTo(0, size.height);
          path.close();
          canvas.drawPath(
            path,
            Paint()..color = Color.lerp(c0, c1, row / 4.2)!.withValues(alpha: 0.92),
          );
        }
        canvas.drawCircle(
          Offset(size.width * 0.72, size.height * 0.28),
          size.shortestSide * 0.16,
          Paint()..color = c2,
        );
        break;
      case 'layers':
        canvas.drawRect(rect, Paint()..color = c3);
        final bands = [c0, c1, c2, c3];
        for (int i = 0; i < bands.length; i++) {
          final bandRect = Rect.fromLTWH(
            size.width * (0.06 + i * 0.14),
            size.height * (0.14 + i * 0.13),
            size.width * (0.76 - i * 0.12),
            size.height * 0.52,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(bandRect, const Radius.circular(18)),
            Paint()..color = bands[i].withValues(alpha: i == 0 ? 0.95 : 0.84),
          );
        }
        break;
      case 'wash':
        canvas.drawRect(
          rect,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [c0, c1, c3],
            ).createShader(rect),
        );
        canvas.drawCircle(
          Offset(size.width * 0.25, size.height * 0.35),
          size.shortestSide * 0.45,
          Paint()..color = c2.withValues(alpha: 0.28),
        );
        canvas.drawCircle(
          Offset(size.width * 0.78, size.height * 0.65),
          size.shortestSide * 0.5,
          Paint()..color = c0.withValues(alpha: 0.26),
        );
        break;
      default: // mineral
        canvas.drawRect(rect, Paint()..color = c3.withValues(alpha: 0.45));
        final count = math.min(4, math.max(palette.length, 3));
        final radius = size.shortestSide * 0.24;
        for (int i = 0; i < count; i++) {
          final cx = size.width * ((i + 0.8) / (count + 0.6));
          final cy = size.height * (i.isEven ? 0.44 : 0.58);
          canvas.drawCircle(
            Offset(cx, cy),
            radius * 1.15,
            Paint()..color = Colors.black.withValues(alpha: 0.08),
          );
          canvas.drawCircle(
            Offset(cx, cy),
            radius,
            Paint()..color = _at(i, c0),
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant IllustrativeArtPainter oldDelegate) {
    return oldDelegate.motif != motif || oldDelegate.palette != palette;
  }
}
