import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_font.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = List.generate(
    20,
    (index) => {
      'name': 'User ${index + 1}',
      'post': 'Post #${index + 1}',
      'description': 'Interacted with your update ${index + 1}',
    },
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return ListTile(
            leading: Icon(
              Icons.person,
              size: ScreenUtil().setSp(36),
              color: fbPrimary,
            ),
            title: CustomFont(
              text: item['name']!,
              fontSize: ScreenUtil().setSp(16),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: 'Posted: ${item['post']}',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black87,
                ),
                CustomFont(
                  text: item['description']!,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
            trailing: const Icon(Icons.more_horiz),
          );
        },
      ),
    );
  }
}