import 'package:flutter/material.dart';

import '../i18n/vidhi_text.dart';

/// The boxes of a full written address. They are saved as one line, such as
/// "No. 304, Floor 3, Block B, Building Sunrise Apartments, 4th Cross, HSR Layout, Near Ganesh Temple",
/// and read back into the same boxes for editing.
class VidhiAddressForm {
  static final _saved = RegExp(
    r'^(?:No\. ([^,]+), )?(?:Floor ([^,]+), )?(?:Block ([^,]+), )?(?:Building ([^,]+), )?(.*?)(?:, Near ([^,]+))?$',
  );

  final flat = TextEditingController();
  final floor = TextEditingController();
  final block = TextEditingController();
  final building = TextEditingController();
  final street = TextEditingController();
  final landmark = TextEditingController();

  List<TextEditingController> get _boxes => [
    flat,
    floor,
    block,
    building,
    street,
    landmark,
  ];

  VidhiAddressForm([String line = '']) {
    this.line = line;
  }

  String get line {
    String part(TextEditingController box, String label) {
      final typed = box.text
          .replaceAll(',', ' ')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      // Someone may type "Block B" in the Block box.
      final value = typed.replaceFirst(
        RegExp('^${RegExp.escape(label)}\\s+', caseSensitive: false),
        '',
      );
      return value.isEmpty ? '' : '$label $value';
    }

    return [
      part(flat, 'No.'),
      part(floor, 'Floor'),
      part(block, 'Block'),
      part(building, 'Building'),
      street.text.replaceAll(RegExp(r'\s+'), ' ').trim(),
      part(landmark, 'Near'),
    ].where((p) => p.isNotEmpty).join(', ');
  }

  set line(String value) {
    final match = _saved.firstMatch(value.replaceAll('\n', ' ').trim());
    for (final (i, box) in _boxes.indexed) {
      box.text = match?[i + 1] ?? '';
    }
  }

  /// What is missing, in the chosen language; null when the address is complete.
  String? get error {
    if (flat.text.trim().isEmpty && building.text.trim().isEmpty) {
      return tr('Add the flat or house number, or the building name');
    }
    if (street.text.trim().isEmpty) return tr('Add the street and area');
    return null;
  }

  void dispose() {
    for (final box in _boxes) {
      box.dispose();
    }
  }
}

class VidhiAddressFields extends StatelessWidget {
  final VidhiAddressForm form;

  const VidhiAddressFields({super.key, required this.form});

  Widget _box(
    TextEditingController box,
    String label,
    int maxLength, {
    int maxLines = 1,
  }) => TextField(
    controller: box,
    maxLength: maxLength,
    minLines: 1,
    maxLines: maxLines,
    textCapitalization: TextCapitalization.words,
    textInputAction: TextInputAction.next,
    decoration: InputDecoration(labelText: label, counterText: ''),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14,
      children: [
        Row(
          spacing: 12,
          children: [
            Expanded(child: _box(form.flat, tr('Flat / house no.'), 20)),
            Expanded(child: _box(form.floor, tr('Floor'), 10)),
          ],
        ),
        _box(form.building, tr('Building / apartment name'), 60),
        _box(form.block, tr('Block / tower'), 20),
        _box(form.street, tr('Street and area'), 160, maxLines: 3),
        _box(form.landmark, tr('Landmark (optional)'), 60),
      ],
    );
  }
}
