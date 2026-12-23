import 'package:flutter_test/flutter_test.dart';
import 'package:vidhi_core/vidhi_core.dart';

void main() {
  test('VidhiStrings resolves hi/kn/en with fallback', () {
    expect(VidhiStrings.t('en', 'book_now'), 'Book Puja');
    expect(VidhiStrings.t('hi', 'book_now'), 'पूजा बुक करें');
    expect(VidhiStrings.t('kn', 'book_now'), 'ಪೂಜೆ ಬುಕ್ ಮಾಡಿ');
    expect(VidhiStrings.t('fr', 'book_now'), 'पूजा बुक करें');
  });

  test('PujaModel parses catalog JSON cleanly', () {
    final model = PujaModel.fromJson({
      'id': 'p1',
      'slug': 'satyanarayan-katha',
      'name': 'Satyanarayan Katha',
      'description': 'Traditional puja',
      'defaultDurationMinutes': 120,
      'samagriMode': 'CUSTOMER_ARRANGES',
      'basePriceInr': 3100,
      'samagriChecklist': [
        {'item': 'Kalash', 'quantity': '1'},
      ],
    });
    expect(model.name, 'Satyanarayan Katha');
    expect(model.basePriceInr, 3100);
    expect(model.samagriChecklist.length, 1);
  });
}
