import 'package:playmu/services/window/window_service.dart';
import 'package:window_manager/window_manager.dart';

class WindowServiceImpl extends WindowService {
  const new({required this.title});

  final String title;

  static Window? _window;

  @override
  WindowService init() {
    _window = WindowManager.instance.getCurrent();
    _initCheck();

    _window?.title = title;
    _window?.isMovable = false;
    _window?.isClosable = false;
    _window?.isFullScreen = true;
    _window?.isResizable = false;
    _window?.isMaximizable = false;
    _window?.isMinimizable = false;
    _window?.titleBarStyle = .hidden;
    _window?.isFullScreenable = false;
    _window?.isWindowControlButtonsVisible = false;

    _window?.setVisualEffect(.none);
    _window?.setContentUnderTitleBar(true);
    _window?.setCornerPreference(.default_);

    return this;
  }

  @override
  void dispose() {
    _initCheck();
    _window?.close();
    _window = null;
  }

  @override
  void show() {
    _initCheck();
    _window?.show();
  }

  @override
  void close() {
    _initCheck();
    _window?.close();
  }

  @override
  void focus() {
    _initCheck();
    _window?.focus();
  }

  @override
  void restore() {
    _initCheck();
    _window?.restore();
  }

  @override
  void maximize() {
    _initCheck();
    _window?.maximize();
  }

  @override
  void minimize() {
    _initCheck();
    _window?.minimize();
  }

  @override
  void unmaximize() {
    _initCheck();
    _window?.unmaximize();
  }

  void _initCheck() {
    if (_window != null) return;
    throw Exception('Failed to initialize the [WindowService].');
  }
}
