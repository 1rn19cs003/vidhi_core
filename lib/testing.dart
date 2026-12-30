/// Checks for the tests of apps that use this package. Do not import it in an app.
library;

import 'dart:io';

import 'src/i18n/vidhi_text.dart';

/// Texts passed to `tr(...)` in [folder] that have no Hindi and Kannada version yet.
Set<String> missingVidhiTexts([String folder = 'lib']) => {
  for (final file in Directory(
    folder,
  ).listSync(recursive: true).whereType<File>())
    if (file.path.endsWith('.dart'))
      ..._trTexts(
        file.readAsStringSync(),
      ).where((text) => !vidhiTexts.containsKey(text)),
};

/// The texts passed to `tr(...)` as literals in one source file.
Iterable<String> _trTexts(String source) sync* {
  final call = RegExp(
    r'''\btr\(\s*((?:'(?:\\.|[^'\\])*'\s*|"(?:\\.|[^"\\])*"\s*)+)''',
  );
  final part = RegExp(r''''((?:\\.|[^'\\])*)'|"((?:\\.|[^"\\])*)"''');
  for (final m in call.allMatches(source)) {
    yield part
        .allMatches(m[1]!)
        .map((p) => p[1] ?? p[2]!)
        .join()
        .replaceAll(r'\n', '\n')
        .replaceAll(r"\'", "'")
        .replaceAll(r'\"', '"')
        .replaceAll(r'\$', r'$');
  }
}
