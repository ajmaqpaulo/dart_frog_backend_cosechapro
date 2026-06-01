import 'dart:io';

/// Misma firma PAANDRADE que el resto del portafolio. Se imprime una sola
/// vez al boot via la guarda `_booted` en `_middleware.dart`.
void printBanner(String subtitle) {
  const banner = r'''

     ____   _    _   _ ____  ____      _    ____  _____
    |  _ \ / \  | \ | |  _ \|  _ \    / \  |  _ \| ____|
    | |_) / _ \ |  \| | | | | |_) |  / _ \ | | | |  _|
    |  __/ ___ \| |\  | |_| |  _ <  / ___ \| |_| | |___
    |_| /_/   \_\_| \_|____/|_| \_\/_/   \_\____/|_____|
''';
  stdout.writeln(banner);
  stdout.writeln('    $subtitle');
  stdout.writeln();
}
