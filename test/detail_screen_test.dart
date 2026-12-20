import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:beldua_mobprog/screens/detail_screen.dart';
import 'package:beldua_mobprog/widgets/post_card.dart';

Widget _testApp(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(412, 715),
    builder: (_, _) => MaterialApp(home: Scaffold(body: child)),
  );
}

void main() {
  testWidgets(
    'opening a post shows its details and the Like button increments',
    (tester) async {
      await tester.pumpWidget(
        _testApp(
          const PostCard(
            userName: 'Test User',
            postContent: 'A test post',
            date: 'December 20, 2026',
            numOfLikes: 12,
          ),
        ),
      );

      await tester.tap(find.text('A test post'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Test User'), findsNWidgets(2));
      expect(find.text('12'), findsOneWidget);

      await tester.tap(find.byType(TextButton).first);
      await tester.pump();

      expect(find.text('13'), findsOneWidget);
    },
  );
}
