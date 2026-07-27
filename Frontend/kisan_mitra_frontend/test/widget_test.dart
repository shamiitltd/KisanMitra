import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:kisan_mitra_frontend/main.dart';

void main() {
  testWidgets('App basic smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: KisanMitraApp()));

    // Verify that the Home Screen is displayed.
    expect(find.text('Kisan Mitra'), findsOneWidget);
  });
}
