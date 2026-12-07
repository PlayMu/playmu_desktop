import 'package:flutter_modular/flutter_modular.dart';
import 'package:material_ui/material_ui.dart';
import 'package:playmu/routing/modules/app_module.dart';
import 'package:playmu/services/window/window_service_impl.dart';

const _title = 'PlayMu';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  const WindowServiceImpl(_title).init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => ModularApp(
    module: AppModule(),
    defaultTransition: TransitionType.fade,
    child: Builder(
      builder: (context) => WidgetsApp.router(
        title: _title,
        color: const .new(0xFF3E33),
        locale: const .new('en', 'US'),
        debugShowCheckedModeBanner: false,
        textStyle: const .new(fontFamily: 'Inter'),
        routerConfig: ModularApp.routerConfigOf(context),
      ),
    ),
  );
}
