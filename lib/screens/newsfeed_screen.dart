import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<String> _userNames = [
    'Porman',
    'Inday',
    'Justin Sala',
    'Dash Dash',
    'Gervy Gundang',
    'Richard Miranda',
    'Marco Reyes',
    'Sofia Cruz',
    'Liam Santos',
    'Chloe Mendoza',
  ];

  static final List<Map<String, Object>> posts = List.generate(
    10,
    (index) => {
      'userName': _userNames[index],
      'postContent': index == 0
          ? 'Kamusta'
          : index == 1
          ? 'Hello Porman'
          : 'Post update number ${index + 1}',
      'numOfLikes': (index + 1) * 50,
      'date': 'December ${index + 1}, 2026',
      'hasImage': index % 3 == 1,
    },
  );

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          date: post['date'] as String,
          assetImage: index == 1
              ? 'assets/images/inday.jpeg'
              : post['hasImage'] as bool
              ? 'assets/images/damby.jpeg'
              : null,
          avatarImage: index == 1 ? 'assets/images/inday.jpeg' : null,
        );
      },
    );
  }
}
