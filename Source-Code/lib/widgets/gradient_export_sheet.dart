import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/custom_gradient.dart';
import '../services/gradient_file.dart';

enum GradientExportFormat { css, dartCode, svg, json, hex }

extension on GradientExportFormat {
  String get label => switch (this) {
        GradientExportFormat.css => 'CSS',
        GradientExportFormat.dartCode => 'Flutter / Dart',
        GradientExportFormat.svg => 'SVG',
        GradientExportFormat.json => 'JSON',
        GradientExportFormat.hex => 'Hex list',
      };

  String get extension => switch (this) {
        GradientExportFormat.css => 'css',
        GradientExportFormat.dartCode => 'dart',
        GradientExportFormat.svg => 'svg',
        GradientExportFormat.json => 'json',
        GradientExportFormat.hex => 'txt',
      };

  String codeFor(CustomGradient gradient) => switch (this) {
        GradientExportFormat.css => gradient.toCss(),
        GradientExportFormat.dartCode => gradient.toDart(),
        GradientExportFormat.svg => gradient.toSvg(),
        GradientExportFormat.json => gradient.toJsonString(),
        GradientExportFormat.hex => gradient.cssStops,
      };
}

Future<void> showGradientExportSheet(
  BuildContext context, {
  required CustomGradient gradient,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _GradientExportSheet(gradient: gradient),
  );
}

class _GradientExportSheet extends StatefulWidget {
  const _GradientExportSheet({required this.gradient});

  final CustomGradient gradient;

  @override
  State<_GradientExportSheet> createState() => _GradientExportSheetState();
}

class _GradientExportSheetState extends State<_GradientExportSheet> {
  GradientExportFormat _format = GradientExportFormat.css;

  String get _code => _format.codeFor(widget.gradient);

  String _fileName() {
    final slug = widget.gradient.name
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    return '${slug.isEmpty ? 'colora-gradient' : slug}.${_format.extension}';
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: _code));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${_format.label} to clipboard')),
    );
  }

  Future<void> _download() async {
    final messenger = ScaffoldMessenger.of(context);
    final fileName = _fileName();
    try {
      final path = await saveGradientFile(fileName, _code);
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Exported $fileName${path != null && path != fileName ? ' to $path' : ''}')),
      );
    } catch (_) {
      if (!mounted) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save file — copy the code instead')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Export gradient', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            widget.gradient.name,
            style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 14),
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: widget.gradient.toFlutterGradient(),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outlineVariant),
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final format in GradientExportFormat.values) ...[
                  ChoiceChip(
                    label: Text(format.label),
                    selected: _format == format,
                    onSelected: (_) => setState(() => _format = format),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            constraints: const BoxConstraints(maxHeight: 220),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: SingleChildScrollView(
              child: SelectableText(
                _code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: _copy,
                  icon: const Icon(Icons.copy_outlined),
                  label: const Text('Copy code'),
                ),
              ),
              if (!kIsWeb) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _download,
                    icon: const Icon(Icons.download_outlined),
                    label: const Text('Download'),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
