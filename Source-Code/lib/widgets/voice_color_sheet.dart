import 'dart:async';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../services/color_identification.dart';
import '../services/voice_color_assistant.dart';
import '../theme/app_theme.dart';

class VoiceColorSheet extends StatefulWidget {
  const VoiceColorSheet({super.key, this.currentColor, this.currentMatch});

  final Color? currentColor;
  final ColorMatch? currentMatch;

  static Future<void> show(
    BuildContext context, {
    Color? currentColor,
    ColorMatch? currentMatch,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) =>
          VoiceColorSheet(currentColor: currentColor, currentMatch: currentMatch),
    );
  }

  @override
  State<VoiceColorSheet> createState() => _VoiceColorSheetState();
}

class _VoiceColorSheetState extends State<VoiceColorSheet> {
  final SpeechToText _speech = SpeechToText();
  final FlutterTts _tts = FlutterTts();
  final TextEditingController _textController = TextEditingController();

  bool _speechReady = false;
  bool _listening = false;
  bool _speaking = false;
  String _status = 'Tap the mic and ask about any color.';
  VoiceColorAnswer? _answer;

  @override
  void initState() {
    super.initState();
    unawaited(_initSpeech());
    unawaited(_initTts());
  }

  Future<void> _initSpeech() async {
    try {
      final ready = await _speech.initialize(
        onStatus: (status) {
          if (!mounted) return;
          final listening = status == 'listening';
          setState(() {
            _listening = listening;
            if (!listening && _status == 'Listening...') {
              _status = 'Tap the mic and ask about any color.';
            }
          });
        },
        onError: (error) {
          if (!mounted) return;
          setState(() {
            _listening = false;
            _status = 'Mic unavailable: ${error.errorMsg}';
          });
        },
      );
      if (!mounted) return;
      setState(() {
        _speechReady = ready;
        if (!ready) {
          _status = 'Speech recognition not available. Type your question below.';
        }
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _speechReady = false;
        _status = 'Speech recognition not available. Type your question below.';
      });
    }
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(0.48);
      await _tts.setPitch(1.0);
      _tts.setCompletionHandler(() {
        if (mounted) setState(() => _speaking = false);
      });
      _tts.setCancelHandler(() {
        if (mounted) setState(() => _speaking = false);
      });
    } catch (_) {}
  }

  Future<void> _toggleListening() async {
    if (_listening) {
      await _speech.stop();
      if (mounted) setState(() => _listening = false);
      return;
    }
    if (!_speechReady) {
      await _initSpeech();
      if (!_speechReady) return;
    }
    setState(() {
      _status = 'Listening...';
      _listening = true;
    });
    await _speech.listen(
      listenOptions: SpeechListenOptions(
        listenFor: const Duration(seconds: 12),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
      ),
      onResult: (result) {
        if (!mounted) return;
        _textController.text = result.recognizedWords;
        _textController.selection = TextSelection.fromPosition(
          TextPosition(offset: _textController.text.length),
        );
        if (result.finalResult && result.recognizedWords.trim().isNotEmpty) {
          _handleQuestion(result.recognizedWords);
        } else {
          setState(() {});
        }
      },
    );
  }

  Future<void> _handleQuestion(String question) async {
    final q = question.trim();
    if (q.isEmpty) return;
    await _speech.stop();
    final answer = VoiceColorAssistant.answer(q, currentColor: widget.currentColor);
    if (!mounted) return;
    setState(() {
      _answer = answer;
      _listening = false;
      _status = 'Answer ready.';
    });
    await _speak(answer.spokenText);
  }

  Future<void> _speak(String text) async {
    try {
      await _tts.stop();
      setState(() => _speaking = true);
      await _tts.speak(text);
    } catch (_) {
      if (mounted) setState(() => _speaking = false);
    }
  }

  Future<void> _stopSpeaking() async {
    await _tts.stop();
    if (mounted) setState(() => _speaking = false);
  }

  @override
  void dispose() {
    _speech.stop();
    _tts.stop();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final match = widget.currentMatch;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: scheme.outlineVariant,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Color Voice Assistant',
                          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          _status,
                          style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: _speaking ? 'Stop speaking' : 'Close',
                    onPressed: _speaking ? _stopSpeaking : () => Navigator.pop(context),
                    icon: Icon(_speaking ? Icons.stop_circle_outlined : Icons.close),
                  ),
                ],
              ),
              if (match != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: scheme.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: match.color,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: scheme.outlineVariant),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Live color: ${match.name} ${match.hexCode} · ${match.pigment.name}',
                          style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 14),
              TextField(
                controller: _textController,
                textInputAction: TextInputAction.send,
                onSubmitted: _handleQuestion,
                decoration: InputDecoration(
                  hintText: 'Ask about any color...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    tooltip: 'Ask',
                    onPressed: () => _handleQuestion(_textController.text),
                    icon: Icon(Icons.send_rounded, color: scheme.primary),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _SuggestionChip(
                    label: 'What is this color?',
                    onTap: () {
                      _textController.text = 'What is this color?';
                      _handleQuestion('What is this color?');
                    },
                  ),
                  _SuggestionChip(
                    label: 'Tell me about ultramarine',
                    onTap: () {
                      _textController.text = 'Tell me about ultramarine';
                      _handleQuestion('Tell me about ultramarine');
                    },
                  ),
                  _SuggestionChip(
                    label: 'Blue pigment',
                    onTap: () {
                      _textController.text = 'Which pigment is blue?';
                      _handleQuestion('Which pigment is blue?');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _toggleListening,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: _listening ? scheme.error : scheme.primary,
                        foregroundColor: _listening ? scheme.onError : scheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: Icon(_listening ? Icons.mic : Icons.mic_none),
                      label: Text(_listening ? 'Listening... tap to stop' : 'Ask by voice'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (_answer != null)
                    IconButton.filledTonal(
                      tooltip: _speaking ? 'Stop' : 'Read aloud',
                      onPressed: _speaking ? _stopSpeaking : () => _speak(_answer!.spokenText),
                      icon: Icon(_speaking ? Icons.stop : Icons.volume_up_outlined),
                    ),
                ],
              ),
              if (_answer != null) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: scheme.primary.withValues(alpha: 0.18)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_answer!.color != null)
                        Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: _answer!.color,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: scheme.outlineVariant),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _answer!.pigment?.name ?? 'Color',
                              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      if (_answer!.color != null) const SizedBox(height: 10),
                      Text(
                        _answer!.displayText,
                        style: textTheme.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: onTap,
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
