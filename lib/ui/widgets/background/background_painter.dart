part of 'background.dart';

class _BackgroundPainter extends CustomPainter {
  const new({
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.shader,
    required this.animation,
  }) : super(repaint: animation);

  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;

  final FragmentShader shader;
  final Animation<double> animation;

  @override
  bool shouldRepaint(
    covariant _BackgroundPainter old,
  ) => old.shader != shader || old.animation != animation;

  @override
  void paint(Canvas canvas, Size size) {
    const glow = 1.0;
    const reflection = 1.0;
    const waveScale = 1.0;
    const glassOpacity = 1.0;
    const waveAmplitude = 1.0;

    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, animation.value * pi * 2.0);

    shader
      ..setFloat(18, glow)
      ..setFloat(19, reflection)
      ..setFloat(15, waveScale)
      ..setFloat(17, glassOpacity)
      ..setFloat(16, waveAmplitude);

    _setColor(7, primaryColor);
    _setColor(11, secondaryColor);
    _setColor(3, backgroundColor);

    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  void _setColor(int index, Color color) => shader
    ..setFloat(index, color.r)
    ..setFloat(index + 1, color.g)
    ..setFloat(index + 2, color.b)
    ..setFloat(index + 3, color.a);
}
