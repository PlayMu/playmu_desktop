import 'package:flutter/widgets.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:playmu/ui/widgets/background/background.dart';

class RootScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(
    BuildContext context,
  ) => const Background(child: RouterOutlet());
}
