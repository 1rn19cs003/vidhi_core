import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vidhi_core/vidhi_core.dart';

void main() {
  testWidgets('shows the score on the photo, or New without reviews', (
    tester,
  ) async {
    vidhiLanguage.value = 'en';
    final api = VidhiApiClient(baseUrl: 'http://test');
    await tester.pumpWidget(
      MaterialApp(
        home: Row(
          children: [
            VidhiPanditAvatar(
              api: api,
              name: 'Ravi',
              rating: 4.56,
              ratingCount: 12,
            ),
            VidhiPanditAvatar(api: api, name: 'Mohan'),
          ],
        ),
      ),
    );
    expect(find.text('4.6'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('R'), findsOneWidget);
  });
}
