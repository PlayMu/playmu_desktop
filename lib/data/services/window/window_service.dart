import 'package:playmu/data/services/service.dart';

abstract class WindowService extends Service {
  const new();

  void show();
  void close();
  void focus();
  void restore();
  void maximize();
  void minimize();
  void unmaximize();
}
