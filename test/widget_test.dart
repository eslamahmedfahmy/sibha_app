import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sibha_app/main.dart';

void main() {
  testWidgets('the app opens on the splash screen', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);

    // Tear the tree down before the splash timer fires, so the test does not end
    // with a pending timer from the next screen.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
