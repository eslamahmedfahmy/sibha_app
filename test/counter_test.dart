import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sibha_app/shared/components/body_layout.dart';

void main() {
  testWidgets('a tap counts, the count is saved, and reset clears it',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, child) =>
          const MaterialApp(home: Scaffold(body: BodyLayout())),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(InkWell).first);
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    // The save is debounced, so it lands shortly after the tap, not on it.
    await tester.pump(const Duration(milliseconds: 500));
    expect((await SharedPreferences.getInstance()).getInt('saved'), 1);

    await tester.tap(find.text('تصفير العداد'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
    expect((await SharedPreferences.getInstance()).getInt('saved'), isNull);
  });
}
