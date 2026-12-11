import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:beldua_mobprog/widgets/custom_info.dart';

Widget _testApp(CustomInfo child) {
  return ScreenUtilInit(
    designSize: const Size(412, 715),
    builder: (_, _) => MaterialApp(home: Scaffold(body: child)),
  );
}

void main() {
  testWidgets('uses a placeholder when no avatar image is provided', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(const CustomInfo(name: 'Test', description: 'Notification')),
    );

    expect(find.byIcon(Icons.person), findsOneWidget);
  });

  testWidgets('uses a placeholder when a network avatar fails to load', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        const CustomInfo(
          name: 'Test',
          description: 'Notification',
          networkImage: 'https://example.invalid/avatar.png',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.person), findsOneWidget);
  });
}
