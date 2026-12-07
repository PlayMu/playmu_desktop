part of 'background.dart';

class _BackgroundPaint extends StatelessWidget {
  const new({
    required this.shader,
    required this.controller,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
  });

  final FragmentShader shader;
  final AnimationController controller;

  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      size: .infinite,
      painter: _BackgroundPainter(
        shader: shader,
        animation: controller,
        primaryColor: primaryColor,
        secondaryColor: secondaryColor,
        backgroundColor: backgroundColor,
      ),
    ),
  );
}
