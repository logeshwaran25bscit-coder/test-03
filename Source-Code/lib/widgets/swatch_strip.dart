import 'package:material_ui/material_ui.dart';

class SwatchStrip extends StatelessWidget {
  const SwatchStrip({
    super.key,
    required this.colors,
    this.height = 10,
    this.radius = 6,
  });

  final List<Color> colors;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        child: Row(
          children: [
            for (final color in colors)
              Expanded(child: ColoredBox(color: color)),
          ],
        ),
      ),
    );
  }
}
