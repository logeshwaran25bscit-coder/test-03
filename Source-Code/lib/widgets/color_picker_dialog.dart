import 'package:material_ui/material_ui.dart';

import '../models/custom_gradient.dart';

Future<Color?> showColorPickerDialog(
  BuildContext context, {
  required Color initialColor,
}) async {
  return showDialog<Color>(
    context: context,
    builder: (_) => _ColorPickerDialog(initialColor: initialColor),
  );
}

class _ColorPickerDialog extends StatefulWidget {
  const _ColorPickerDialog({required this.initialColor});

  final Color initialColor;

  @override
  State<_ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<_ColorPickerDialog> {
  late HSVColor _hsv = HSVColor.fromColor(widget.initialColor);
  late final TextEditingController _hex = TextEditingController(
    text: CustomGradient.hexOf(widget.initialColor),
  );

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  void _updateHsv(HSVColor next) {
    setState(() {
      _hsv = next;
      _hex.text = CustomGradient.hexOf(next.toColor());
    });
  }

  void _updateFromPosition(Offset position, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final saturation = (position.dx / size.width).clamp(0.0, 1.0);
    final value = (1 - position.dy / size.height).clamp(0.0, 1.0);
    _updateHsv(_hsv.withSaturation(saturation).withValue(value));
  }

  void _applyHex(String raw) {
    final parsed = CustomGradient.tryParseHex(raw);
    if (parsed != null) {
      _updateHsv(HSVColor.fromColor(parsed));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final color = _hsv.toColor();
    final pureHue = HSVColor.fromAHSV(1, _hsv.hue, 1, 1).toColor();
    final indicatorX = _hsv.saturation;
    final indicatorY = 1 - _hsv.value;

    return AlertDialog(
      title: const Text('Pick a color'),
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final boxSize = Size(
                  constraints.maxWidth.isFinite ? constraints.maxWidth : 320,
                  180,
                );
                return GestureDetector(
                  onTapDown: (details) =>
                      _updateFromPosition(details.localPosition, boxSize),
                  onPanUpdate: (details) =>
                      _updateFromPosition(details.localPosition, boxSize),
                  child: Container(
                    height: boxSize.height,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.white, pureHue],
                            ),
                          ),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, Colors.black],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          left: indicatorX * boxSize.width - 11,
                          top: indicatorY * boxSize.height - 11,
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: Colors.white, width: 3),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Stack(
              children: [
                Container(
                  height: 18,
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF0000),
                        Color(0xFFFFFF00),
                        Color(0xFF00FF00),
                        Color(0xFF00FFFF),
                        Color(0xFF0000FF),
                        Color(0xFFFF00FF),
                        Color(0xFFFF0000),
                      ],
                    ),
                  ),
                ),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Colors.transparent,
                    inactiveTrackColor: Colors.transparent,
                    trackHeight: 2,
                    thumbColor: Colors.white,
                  ),
                  child: Slider(
                    value: _hsv.hue,
                    max: 360,
                    onChanged: (hue) => _updateHsv(_hsv.withHue(hue)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: scheme.outlineVariant),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _hex,
                    onSubmitted: _applyHex,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'Hex code',
                      hintText: '#6E4BE8',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () => _applyHex(_hex.text),
                  child: const Text('Apply'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Tap or drag the square for saturation and brightness.',
              style: textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, color),
          child: const Text('Use color'),
        ),
      ],
    );
  }
}
