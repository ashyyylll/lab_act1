import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/screens/home_screen.dart';
import '/screens/newsfeed_screen.dart';

void main() => runApp(const DambyPeysbok());

class DambyPeysbok extends StatelessWidget {
  const DambyPeysbok({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Peysbok',
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => NewsFeedScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
