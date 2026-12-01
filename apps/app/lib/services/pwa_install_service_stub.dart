import 'dart:async';

import 'package:advent_door/services/pwa_install_service.dart';

class _StubPwaInstallService implements PwaInstallService {
  final StreamController<PwaInstallMode> _controller =
      StreamController<PwaInstallMode>.broadcast();

  @override
  PwaInstallMode get mode => PwaInstallMode.unsupported;

  @override
  Stream<PwaInstallMode> get modeChanges => _controller.stream;

  @override
  Future<bool> promptInstall() async => false;

  @override
  void dispose() {
    unawaited(_controller.close());
  }
}

PwaInstallService createPlatformPwaInstallService() =>
    _StubPwaInstallService();
