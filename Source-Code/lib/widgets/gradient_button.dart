import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class GradientButton extends StatefulWidget {
  const GradientButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.gradient = AppTheme.primaryGradient,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
  });

  const GradientButton.icon({
    super.key,
    required this.onPressed,
    required this.label,
    required this.icon,
    this.gradient = AppTheme.primaryGradient,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
  });

  final VoidCallback? onPressed;
  final String label;
  final IconData? icon;
  final Gradient gradient;
  final EdgeInsetsGeometry padding;

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final textStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ) ??
        const TextStyle(color: Colors.white, fontWeight: FontWeight.w700);

    return AnimatedScale(
      scale: enabled && _pressed ? 0.97 : 1,
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOutCubic,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          gradient: enabled ? widget.gradient : null,
          color: enabled ? null : Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
          boxShadow: enabled
              ? [
                  BoxShadow(
                    color: AppTheme.purple.withValues(alpha: _pressed ? 0.12 : 0.24),
                    blurRadius: _pressed ? 6 : 14,
                    offset: Offset(0, _pressed ? 2 : 5),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onPressed,
            onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
            onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
            onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
            borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
            child: Padding(
              padding: widget.padding,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Icon(widget.icon, size: 18, color: Colors.white),
                    const SizedBox(width: 8),
                  ],
                  Text(widget.label, style: textStyle),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
