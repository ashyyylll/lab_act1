import 'package:material_ui/material_ui.dart';

import '../widgets/custom_info.dart';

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
          return CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            date: 'December 2026',
            profileAssetImage: index == 0 ? 'assets/images/inday.jpeg' : null,
          );
        },
      ),
    );
  }
}
