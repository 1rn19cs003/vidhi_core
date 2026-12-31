import 'package:flutter/foundation.dart';

import 'text_common.dart';
import 'text_customer.dart';
import 'text_messages.dart';
import 'text_muhurat.dart';
import 'text_pandit.dart';

/// Hindi and Kannada for one English text.
typedef VidhiText = (String hi, String kn);

/// Every translated text, by its English wording.
const Map<String, VidhiText> vidhiTexts = {
  ...commonTexts,
  ...customerTexts,
  ...messageTexts,
  ...muhuratTexts,
  ...panditTexts,
};

/// Languages a Pandit can speak: code and English name (show with [tr]).
const vidhiSpokenLanguages = {
  'kn': 'Kannada',
  'hi': 'Hindi',
  'en': 'English',
  'ta': 'Tamil',
  'te': 'Telugu',
  'mr': 'Marathi',
  'sa': 'Sanskrit',
};

/// The language the whole app is shown in: `en`, `hi` or `kn`.
final ValueNotifier<String> vidhiLanguage = ValueNotifier('hi');

String? _lookup(String english) {
  final text = vidhiTexts[english];
  return switch (vidhiLanguage.value) {
    'hi' => text?.$1,
    'kn' => text?.$2,
    _ => english,
  };
}

/// [english] in the chosen language, with `{0}`, `{1}` … replaced by [args].
/// Text without a translation (names, addresses) comes back unchanged.
String tr(String english, [List<Object?> args = const []]) {
  final text = _lookup(english) ?? english;
  if (args.isEmpty) return text;
  return text.replaceAllMapped(
    RegExp(r'\{(\d)\}'),
    (m) => '${args[int.parse(m[1]!)]}',
  );
}

/// Translates a message sent by the server, also when it contains a number or a code.
String trServer(String message) {
  for (final MapEntry(key: written, value: plain) in serverWording.entries) {
    if (_serverPattern(written).hasMatch(message)) return tr(plain);
  }
  if (vidhiTexts.containsKey(message)) return tr(message);
  for (final english in serverPatterns) {
    final match = _serverPattern(english).firstMatch(message);
    if (match != null) {
      return tr(
        english,
        match.groups([for (var i = 1; i <= match.groupCount; i++) i]),
      );
    }
  }
  // Checks written for developers, such as "experienceYears must not be greater than 80"
  if (RegExp(
    r'^(property |[a-z]+[A-Z]?\w*(\.\d+\.\w+)? (must|should) )',
  ).hasMatch(message)) {
    return tr('Please check the details and try again.');
  }
  return message;
}

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// A time from the server as people read it everywhere in both apps, such as `5 Jan 2027 · 4:00 PM`.
String vidhiDateTime(String iso) {
  final at = DateTime.tryParse(iso)?.toLocal();
  if (at == null) return iso;
  final hour = at.hour % 12 == 0 ? 12 : at.hour % 12;
  final minute = at.minute.toString().padLeft(2, '0');
  return '${at.day} ${tr(_months[at.month - 1])} ${at.year} · $hour:$minute ${at.hour < 12 ? 'AM' : 'PM'}';
}

/// Matches [english] with anything in place of `{0}`, `{1}` …
RegExp _serverPattern(String english) => RegExp(
  '^${RegExp.escape(english).replaceAll(RegExp(r'\\\{\d\\\}'), '(.+)')}\$',
  dotAll: true,
);

/// Booking notes with their headings (saved in English) in the chosen language.
String vidhiNotes(String notes) => notes.replaceAllMapped(
  RegExp(r'(^| \| )(Gotra|Sankalp|Note): '),
  (m) => '${m[1]}${tr(m[2]!)}: ',
);

/// The puja's name in the chosen language, from the translations the server sends.
String vidhiPujaName(Map<String, dynamic>? puja) {
  final names = <String, String>{
    for (final t in (puja?['translations'] as List<dynamic>?) ?? const [])
      if (t is Map<String, dynamic> &&
          (t['name'] as String?)?.isNotEmpty == true)
        t['languageCode'] as String: t['name'] as String,
  };
  final name = names[vidhiLanguage.value] ?? names['en'];
  if (name != null) return name;
  final slug = (puja?['slug'] as String?) ?? '';
  if (slug.isEmpty) return tr('Sacred Puja');
  return slug
      .split('-')
      .where((s) => s.isNotEmpty)
      .map((s) => s[0].toUpperCase() + s.substring(1))
      .join(' ');
}
