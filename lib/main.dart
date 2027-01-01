import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'config.dart';
import 'dialog.dart';
import 'object.dart';

void main() {
  runApp(const TeaHexagram());
}

class TeaHexagram extends StatelessWidget {
  const TeaHexagram({super.key});

  static const Color _seed = Color(0xFF3F6B4A);

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: tabName,
          locale: const Locale('zh', 'TW'),
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: _seed),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: _seed,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          home: const MainPage(),
        );
      },
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  static const double _minScale = 0.6;
  static const double _maxScale = 4;
  static const double _imageWidth = 2481;
  static const double _imageHeight = 3544;
  static const double _panStep = 48;

  double translateX = 0;
  double translateY = 0;
  double windowScale = 1;
  Size _viewport = Size.zero;

  void _clampPan() {
    if (_viewport == Size.zero) {
      return;
    }
    if (windowScale <= 1) {
      translateX = 0;
      translateY = 0;
      return;
    }
    final double maxX = _viewport.width * (windowScale - 1) / (2 * windowScale);
    final double maxY = _viewport.height * (windowScale - 1) / (2 * windowScale);
    translateX = translateX.clamp(-maxX, maxX);
    translateY = translateY.clamp(-maxY, maxY);
  }

  void _setScale(double next) {
    setState(() {
      windowScale = next.clamp(_minScale, _maxScale);
      _clampPan();
    });
  }

  void _panBy(double dx, double dy) {
    setState(() {
      translateX += dx / windowScale;
      translateY += dy / windowScale;
      _clampPan();
    });
  }

  void _resetView() {
    setState(() {
      translateX = 0;
      translateY = 0;
      windowScale = 1;
    });
  }

  Future<void> _openTea(PopImage image) async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) => popUpImage(context, image),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.sizeOf(context);
    _viewport = screenSize;
    const double imageRatio = _imageWidth / _imageHeight;
    final double needWidth = screenSize.height * imageRatio;
    final double needHeight = screenSize.width / imageRatio;
    final double scaledWidth = needWidth > screenSize.width ? screenSize.width : needWidth;
    final double scaledHeight = needHeight < screenSize.height ? needHeight : screenSize.height;
    final double anchorX = (screenSize.width - scaledWidth) / 2;
    final double anchorY = (screenSize.height - scaledHeight) / 2;
    final double imageScaleWidth = scaledWidth / _imageWidth;
    final double imageScaleHeight = scaledHeight / _imageHeight;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.equal): () => _setScale(windowScale + 0.2),
        const SingleActivator(LogicalKeyboardKey.add): () => _setScale(windowScale + 0.2),
        const SingleActivator(LogicalKeyboardKey.minus): () => _setScale(windowScale - 0.2),
        const SingleActivator(LogicalKeyboardKey.digit0): _resetView,
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _panBy(_panStep, 0),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _panBy(-_panStep, 0),
        const SingleActivator(LogicalKeyboardKey.arrowUp): () => _panBy(0, _panStep),
        const SingleActivator(LogicalKeyboardKey.arrowDown): () => _panBy(0, -_panStep),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('茶卦易經'),
          ),
          body: SafeArea(
            child: Listener(
              onPointerSignal: (PointerSignalEvent pointerSignal) {
                if (pointerSignal is PointerScrollEvent) {
                  _setScale(windowScale + pointerSignal.scrollDelta.dy * -0.001);
                }
              },
              child: GestureDetector(
                onPanUpdate: (DragUpdateDetails details) {
                  _panBy(details.delta.dx, details.delta.dy);
                },
                child: Transform.scale(
                  scale: windowScale,
                  child: Transform.translate(
                    offset: Offset(translateX, translateY),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/background/MainView.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                      child: Stack(
                        children: popImages.map((PopImage image) {
                          return Positioned(
                            left: image.x * imageScaleWidth + anchorX,
                            top: image.y * imageScaleHeight + anchorY,
                            width: math.max(image.width * imageScaleWidth, 24),
                            height: math.max(image.height * imageScaleHeight, 24),
                            child: Semantics(
                              button: true,
                              label: image.imageName,
                              child: Material(
                                color: colors.primary.withValues(alpha: 0.28),
                                child: InkWell(
                                  onTap: () => _openTea(image),
                                  focusColor: colors.primary.withValues(alpha: 0.45),
                                  hoverColor: colors.primary.withValues(alpha: 0.36),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(
                heroTag: 'zoom-in',
                tooltip: '放大',
                onPressed: windowScale >= _maxScale ? null : () => _setScale(windowScale + 0.2),
                child: const Icon(Icons.zoom_in),
              ),
              const SizedBox(height: 8),
              FloatingActionButton(
                heroTag: 'zoom-out',
                tooltip: '縮小',
                onPressed: windowScale <= _minScale ? null : () => _setScale(windowScale - 0.2),
                child: const Icon(Icons.zoom_out),
              ),
              const SizedBox(height: 8),
              FloatingActionButton(
                heroTag: 'zoom-reset',
                tooltip: '重設檢視',
                onPressed: _resetView,
                child: const Icon(Icons.center_focus_strong),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
