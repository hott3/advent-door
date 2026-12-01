import 'pwa_install_service_stub.dart'
    if (dart.library.js_interop) 'pwa_install_service_web.dart' as impl;

/// Installation capability detected for the current browser environment.
enum PwaInstallMode {
  unsupported,
  nativePrompt,
  iosSafari,
}

/// Platform service for querying PWA installability and triggering prompts.
abstract interface class PwaInstallService {
  PwaInstallMode get mode;
  Stream<PwaInstallMode> get modeChanges;
  Future<bool> promptInstall();
  void dispose();
}

/// Creates the platform-appropriate [PwaInstallService] implementation.
PwaInstallService createPwaInstallService() =>
    impl.createPlatformPwaInstallService();
