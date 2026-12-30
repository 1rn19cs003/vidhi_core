import 'package:flutter/services.dart';

import 'vidhi_text.dart';

/// Turns everything typed into capital letters, as on PAN cards and IFSC codes.
class VidhiCapitals extends TextInputFormatter {
  const VidhiCapitals();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: newValue.text.toUpperCase());
}

/// The last 10 digits of an Indian mobile number, or null when it is not one.
String? vidhiMobile(String text) {
  var digits = text.replaceAll(RegExp(r'\D'), '');
  if (digits.length == 12 && digits.startsWith('91')) {
    digits = digits.substring(2);
  }
  if (digits.length == 11 && digits.startsWith('0')) {
    digits = digits.substring(1);
  }
  return RegExp(r'^[6-9]\d{9}$').hasMatch(digits) ? digits : null;
}

/// The name people use for a document type, in the chosen language.
String vidhiDocumentName(String docType) =>
    switch (docType.replaceAll(' ', '_')) {
      'PHOTO' => tr('Your selfie'),
      'PAN' => tr('PAN card'),
      'DRIVING_LICENCE' => tr('Driving licence'),
      'VOTER_ID' => tr('Voter ID'),
      'BANK_ACCOUNT' => tr('Bank account'),
      'REFERENCE' => tr('Reference'),
      _ => tr(docType.replaceAll('_', ' ')),
    };

/// A reviewer's note. The server puts the document type before it, as in "PHOTO: not clear".
String vidhiReviewNote(String note) {
  final match = RegExp(r'^([A-Z]+(?: [A-Z]+)*): ([^]*)$').firstMatch(note);
  return match == null ? note : '${vidhiDocumentName(match[1]!)}: ${match[2]}';
}

/// What is wrong with a document number, in the chosen language; null when it looks right.
/// The same checks run on the server.
String? vidhiDocumentError(String docType, String value) {
  switch (docType) {
    case 'PAN':
      if (value.length != 10) {
        return tr('A PAN has 10 letters and numbers. You entered {0}.', [
          value.length,
        ]);
      }
      if (!RegExp(r'^[A-Z]{5}\d{4}[A-Z]$').hasMatch(value)) {
        return tr(
          'A PAN has 5 letters, then 4 numbers, then 1 letter, like ABCPE1234F',
        );
      }
      // The fourth letter says who holds the card; P is a person, C a company and so on.
      if (value[3] != 'P') {
        return tr('Use your own PAN. Its fourth letter is P.');
      }
      return null;
    case 'DRIVING_LICENCE':
      return RegExp(r'^[A-Z]{2}\d{13}$').hasMatch(value)
          ? null
          : tr('Driving licence must look like KA0120110012345');
    case 'VOTER_ID':
      return RegExp(r'^[A-Z]{3}\d{7}$').hasMatch(value)
          ? null
          : tr('Voter ID must look like ABC1234567');
    case 'BANK_ACCOUNT':
      return RegExp(r'^\d{9,18}$').hasMatch(value)
          ? null
          : tr('Bank account number must be 9 to 18 digits');
    case 'IFSC':
      return RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(value)
          ? null
          : tr('IFSC must look like HDFC0001234');
    case 'UPI':
      return RegExp(r'^[\w.-]{2,}@[a-zA-Z]{2,}$').hasMatch(value)
          ? null
          : tr('UPI id must look like name@bank');
  }
  return null;
}
