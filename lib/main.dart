import 'package:material_ui/material_ui.dart';
import 'package:playmu/services/window/window_service_impl.dart';

const _title = 'PlayMu';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  const WindowServiceImpl(title: _title).init();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: _title,
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
