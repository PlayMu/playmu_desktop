import 'package:flutter_modular/flutter_modular.dart';
import 'package:playmu/routing/app_routes.dart';
import 'package:playmu/ui/screens/root_screen.dart';

class AppModule extends Module {
  @override
  void register(
    ModularContext c,
  ) => c
    ..route(
      AppRoutes.root,
      child: (_, _) => const RootScreen(),
    );
}
