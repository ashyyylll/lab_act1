import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String date;
  final int numOfLikes;
  final String? profileImageUrl;
  final String? profileAssetImage;
  final String? imageUrl;
  final String? assetImage;
  final bool atProfile;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    this.numOfLikes = 0,
    this.profileImageUrl,
    this.profileAssetImage,
    this.imageUrl,
    this.assetImage,
    this.atProfile = false,
  });

  Widget _fallbackAvatar() {
    return CircleAvatar(
      radius: ScreenUtil().setSp(18),
      backgroundColor: fbLightPrimary,
      child: const Icon(Icons.person, color: Colors.white),
    );
  }

  Widget _buildAvatar() {
    final size = ScreenUtil().setSp(36);

    if (profileAssetImage != null && profileAssetImage!.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: fbLightPrimary,
        child: ClipOval(
          child: Image.asset(
            profileAssetImage!,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.white),
          ),
        ),
      );
    }

    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: fbLightPrimary,
        child: ClipOval(
          child: Image.network(
            profileImageUrl!,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.white),
          ),
        ),
      );
    }

    return _fallbackAvatar();
  }

  void _openDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => DetailScreen(
          userName: name,
          postContent: description,
          date: date,
          numOfLikes: numOfLikes,
          imageUrl: imageUrl,
          assetImage: assetImage,
          profileImageUrl: profileImageUrl,
          profileAssetImage: profileAssetImage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: atProfile ? null : () => _openDetail(context),
      leading: _buildAvatar(),
      title: CustomFont(
        text: name,
        fontSize: ScreenUtil().setSp(16),
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomFont(
            text: 'Posted: $post',
            fontSize: ScreenUtil().setSp(13),
            color: Colors.black,
          ),
          CustomFont(
            text: description,
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey,
            fontStyle: FontStyle.italic,
          ),
          CustomFont(
            text: date,
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey.shade400,
          ),
        ],
      ),
      trailing: const Icon(Icons.more_horiz),
    );
  }
}
