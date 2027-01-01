import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'object.dart';

class Text2Speech extends StatefulWidget {
  const Text2Speech({
    super.key,
    required this.popImage,
    required this.showText,
    required this.onToggleText,
  });

  final PopImage popImage;
  final bool showText;
  final VoidCallback onToggleText;

  @override
  State<Text2Speech> createState() => _Text2SpeechState();
}

class _Text2SpeechState extends State<Text2Speech> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      await _flutterTts.awaitSpeakCompletion(true);
      await _flutterTts.setLanguage('zh-TW');
    } catch (_) {
      // Speech engines are optional on some platforms and in tests.
    }
  }

  Future<void> _speak() async {
    setState(() => _busy = true);
    try {
      await _flutterTts.speak(widget.popImage.imageText);
    } catch (_) {
      // Keep the dialog usable if speech synthesis is unavailable.
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _reset() async {
    try {
      await _flutterTts.stop();
    } catch (_) {}
    if (mounted) {
      setState(() => _busy = false);
    }
  }

  Future<void> _pause() async {
    try {
      await _flutterTts.pause();
    } catch (_) {}
    if (mounted) {
      setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        FilledButton(
          onPressed: _busy ? null : _speak,
          child: const Text('語音解說'),
        ),
        OutlinedButton(
          onPressed: _reset,
          child: const Text('重置語音'),
        ),
        OutlinedButton(
          onPressed: _pause,
          child: const Text('暫停語音'),
        ),
        OutlinedButton(
          onPressed: widget.onToggleText,
          child: Text(widget.showText ? '隱藏文字' : '顯示文字'),
        ),
      ],
    );
  }
}
