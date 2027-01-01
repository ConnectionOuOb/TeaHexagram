import 'package:flutter/material.dart';

import 'object.dart';
import 'tts.dart';

Widget popUpImage(BuildContext context, PopImage popImage) {
  return _TeaDialog(popImage: popImage);
}

class _TeaDialog extends StatefulWidget {
  const _TeaDialog({required this.popImage});

  final PopImage popImage;

  @override
  State<_TeaDialog> createState() => _TeaDialogState();
}

class _TeaDialogState extends State<_TeaDialog> {
  bool _showText = true;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final bool wide = size.width >= 768;
    final PopImage popImage = widget.popImage;
    final double dialogWidth = wide ? 720 : (size.width * 0.92).clamp(280, size.width);
    final double dialogHeight = (size.height * 0.62).clamp(240, size.height * 0.8);

    final Widget image = Image.asset(
      popImage.path2Image,
      fit: BoxFit.contain,
      semanticLabel: popImage.imageName,
    );
    final Widget copy = SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(popImage.description, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          Text(popImage.reason, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );

    return AlertDialog(
      title: Text(popImage.imageName),
      content: SizedBox(
        width: dialogWidth,
        height: dialogHeight,
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: image),
                  if (_showText) ...[
                    const SizedBox(width: 16),
                    Expanded(child: copy),
                  ],
                ],
              )
            : Column(
                children: [
                  Expanded(child: image),
                  if (_showText) ...[
                    const SizedBox(height: 12),
                    Expanded(child: copy),
                  ],
                ],
              ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        Text2Speech(
          popImage: popImage,
          showText: _showText,
          onToggleText: () {
            setState(() {
              _showText = !_showText;
            });
          },
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('關閉'),
        ),
      ],
    );
  }
}
