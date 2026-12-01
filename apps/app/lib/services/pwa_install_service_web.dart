import 'dart:async';
import 'dart:js_interop';

import 'package:advent_door/services/pwa_install_service.dart';

@JS('__adventPwa')
external _AdventPwaJs? get _adventPwa;

extension type _AdventPwaJs._(JSObject _) implements JSObject {
  external JSString getMode();
  external JSPromise<JSBoolean> promptInstall();
  external JSFunction? subscribe(JSFunction callback);
}

class _WebPwaInstallService implements PwaInstallService {
  _WebPwaInstallService() {
    final bridge = _adventPwa;
    if (bridge != null) {
      try {
        _unsubscribeFn = bridge.subscribe(
          ((JSString modeStr) {
            if (!_controller.isClosed) {
              _controller.add(_parseMode(modeStr.toDart));
            }
          }).toJS,
        );
      } catch (_) {
        // Ignore if bridge is unavailable or incompatible.
      }
    }
  }

  final StreamController<PwaInstallMode> _controller =
      StreamController<PwaInstallMode>.broadcast();
  JSFunction? _unsubscribeFn;

  @override
  PwaInstallMode get mode {
    final bridge = _adventPwa;
    if (bridge == null) {
      return PwaInstallMode.unsupported;
    }
    try {
      return _parseMode(bridge.getMode().toDart);
    } catch (_) {
      return PwaInstallMode.unsupported;
    }
  }

  @override
  Stream<PwaInstallMode> get modeChanges => _controller.stream;

  @override
  Future<bool> promptInstall() async {
    final bridge = _adventPwa;
    if (bridge == null) {
      return false;
    }
    try {
      final result = await bridge.promptInstall().toDart;
      return result.toDart;
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {
    final fn = _unsubscribeFn;
    _unsubscribeFn = null;
    if (fn != null) {
      try {
        fn.callAsFunction();
      } catch (_) {}
    }
    unawaited(_controller.close());
  }

  PwaInstallMode _parseMode(String value) {
    return switch (value) {
      'nativePrompt' => PwaInstallMode.nativePrompt,
      'iosSafari' => PwaInstallMode.iosSafari,
      _ => PwaInstallMode.unsupported,
    };
  }
}

PwaInstallService createPlatformPwaInstallService() => _WebPwaInstallService();
