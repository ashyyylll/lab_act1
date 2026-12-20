import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:beldua_mobprog/screens/detail_screen.dart';
import 'package:beldua_mobprog/widgets/custom_info.dart';

Widget _testApp(CustomInformation child) {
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
      _testApp(
        const CustomInformation(
          name: 'Test',
          post: 'Post',
          description: 'Notification',
          date: 'December 2026',
        ),
      ),
    );

    expect(find.byIcon(Icons.person), findsOneWidget);
  });

  testWidgets('uses a placeholder when a network avatar fails to load', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        const CustomInformation(
          name: 'Test',
          post: 'Post',
          description: 'Notification',
          date: 'December 2026',
          profileImageUrl: 'https://example.invalid/avatar.png',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.person), findsOneWidget);
  });

  testWidgets('opens the notification post details when tapped', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        const CustomInformation(
          name: 'Test',
          post: 'Post title',
          description: 'Post description',
          date: 'December 2026',
        ),
      ),
    );

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(find.byType(DetailScreen), findsOneWidget);
    expect(find.text('Post description'), findsOneWidget);
  });
}
