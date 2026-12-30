import 'package:flutter_test/flutter_test.dart';
import 'package:vidhi_core/src/i18n/text_common.dart';
import 'package:vidhi_core/testing.dart';
import 'package:vidhi_core/vidhi_core.dart';

Set<String> _slots(String text) =>
    RegExp(r'\{\d\}').allMatches(text).map((m) => m[0]!).toSet();

void main() {
  tearDown(() => vidhiLanguage.value = 'hi');

  test('every text on screen has a Hindi and a Kannada version', () {
    expect(missingVidhiTexts(), isEmpty);
  });

  test('translations keep the numbers and use one script', () {
    final hindi = RegExp(r'[\u0900-\u0963\u0966-\u097F]');
    final kannada = RegExp(r'[\u0C80-\u0CFF]');
    for (final MapEntry(key: english, value: (hi, kn)) in vidhiTexts.entries) {
      // A translation may leave a code out (such as an internal status), but never add one.
      expect(_slots(english), containsAll(_slots(hi)), reason: english);
      expect(_slots(kn), _slots(hi), reason: english);
      expect(kannada.hasMatch(hi), isFalse, reason: hi);
      expect(hindi.hasMatch(kn), isFalse, reason: kn);
      expect(
        hindi.hasMatch(english) || kannada.hasMatch(english),
        isFalse,
        reason: english,
      );
    }
    expect(vidhiTexts.keys, containsAll(serverPatterns));
    expect(vidhiTexts.keys, containsAll(serverWording.values.toSet()));
  });

  test('tr fills in values and follows the chosen language', () {
    vidhiLanguage.value = 'en';
    expect(tr('{0} of {1} steps done', [3, 8]), '3 of 8 steps done');
    vidhiLanguage.value = 'hi';
    expect(tr('{0} of {1} steps done', [3, 8]), '8 में से 3 काम पूरे');
    vidhiLanguage.value = 'kn';
    expect(tr('Bookings'), 'ಬುಕಿಂಗ್‌ಗಳು');
    expect(tr('Ramesh Bhat'), 'Ramesh Bhat');
  });

  test('server messages with numbers are translated', () {
    vidhiLanguage.value = 'hi';
    expect(trServer('Booking not found'), 'बुकिंग नहीं मिली');
    expect(
      trServer('Pujas can be booked up to 90 days ahead'),
      'पूजा 90 दिन आगे तक की ही बुक हो सकती है',
    );
    expect(trServer('Something new'), 'Something new');
  });

  test('messages for developers are put in plain words, also in English', () {
    vidhiLanguage.value = 'en';
    expect(
      trServer('Booking must be PANDIT_ACCEPTED to pay advance'),
      'This booking has changed, so it cannot be paid now. Please check its new status.',
    );
    expect(
      trServer('Razorpay order creation returned 400: {\n"error": "x"\n}'),
      startsWith('Online payment is not working right now.'),
    );
    expect(
      trServer('Booking in status IN_PROGRESS cannot be cancelled'),
      'This booking can no longer be cancelled.',
    );
    // No status code such as PANDIT_ACCEPTED may reach the screen
    for (final text in serverWording.values) {
      expect(RegExp(r'[A-Z]+_[A-Z]+').hasMatch(text), isFalse, reason: text);
    }
    vidhiLanguage.value = 'hi';
    expect(
      trServer(
        'Daily pilot booking cap (50) reached for this city. Please choose another day.',
      ),
      'आज की सभी बुकिंग भर चुकी हैं। कृपया कल फिर कोशिश करें।',
    );
  });

  test(
    'headings in booking notes are translated, the customer\'s words are not',
    () {
      vidhiLanguage.value = 'hi';
      expect(
        vidhiNotes('Gotra: Kashyap | Note: Ring the bell'),
        'गोत्र: Kashyap | टिप्पणी: Ring the bell',
      );
    },
  );

  test('puja names use the chosen language, then English', () {
    final puja = {
      'slug': 'griha-pravesh',
      'translations': [
        {'languageCode': 'en', 'name': 'Griha Pravesh'},
        {'languageCode': 'hi', 'name': 'गृह प्रवेश'},
      ],
    };
    vidhiLanguage.value = 'hi';
    expect(vidhiPujaName(puja), 'गृह प्रवेश');
    vidhiLanguage.value = 'kn';
    expect(vidhiPujaName(puja), 'Griha Pravesh');
    expect(vidhiPujaName({'slug': 'griha-pravesh'}), 'Griha Pravesh');
  });
}
