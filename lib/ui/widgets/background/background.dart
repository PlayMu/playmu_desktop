import 'dart:math';
import 'dart:ui';

import 'package:flutter/widgets.dart';

part 'background_paint.dart';
part 'background_painter.dart';

class Background extends StatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  State<Background> createState() => _BackgroundState();
}

class _BackgroundState extends State<Background>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Future<FragmentShader> _shaderFuture;

  static const _speed = 1.0;
  static const _frag = 'assets/shaders/background.frag';
  final Future<FragmentProgram> _program = FragmentProgram.fromAsset(_frag);

  @override
  void initState() {
    super.initState();

    _controller = .new(
      vsync: this,
      duration: .new(milliseconds: (80000 / _speed).round()),
    );

    _controller.repeat();
    _shaderFuture = _program.then((program) => program.fragmentShader());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFEB4747);
    const secondaryColor = Color(0xFFEB4747);
    const backgroundColor = Color(0xFF2E0515);

    return FutureBuilder<FragmentShader>(
      future: _shaderFuture,
      builder: (context, snapshot) {
        final shader = snapshot.data;

        if (shader == null) {
          return const ColoredBox(
            color: backgroundColor,
            child: SizedBox.expand(),
          );
        }

        return Stack(
          alignment: .center,
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: backgroundColor),
            _BackgroundPaint(
              shader: shader,
              controller: _controller,
              primaryColor: primaryColor,
              secondaryColor: secondaryColor,
              backgroundColor: backgroundColor,
            ),
            widget.child,
          ],
        );
      },
    );
  }
}
