import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_font.dart';

class CustomInfo extends StatelessWidget {
  final String name;
  final String description;
  final String? assetImage;
  final String? networkImage;

  const CustomInfo({
    super.key,
    required this.name,
    required this.description,
    this.assetImage,
    this.networkImage,
  });

  Widget _fallbackAvatar() {
    return CircleAvatar(
      radius: ScreenUtil().setSp(18),
      backgroundColor: fbLightPrimary,
      child: const Icon(Icons.person, color: Colors.white),
    );
  }

  Widget _buildAvatar() {
    if (assetImage != null && assetImage!.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: fbLightPrimary,
        child: ClipOval(
          child: Image.asset(
            assetImage!,
            width: ScreenUtil().setSp(36),
            height: ScreenUtil().setSp(36),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.white),
          ),
        ),
      );
    }

    if (networkImage != null && networkImage!.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: fbLightPrimary,
        child: ClipOval(
          child: Image.network(
            networkImage!,
            width: ScreenUtil().setSp(36),
            height: ScreenUtil().setSp(36),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.white),
          ),
        ),
      );
    }

    return _fallbackAvatar();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _buildAvatar(),
      title: CustomFont(
        text: name,
        fontSize: ScreenUtil().setSp(16),
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      subtitle: CustomFont(
        text: description,
        fontSize: ScreenUtil().setSp(13),
        color: Colors.grey,
      ),
      trailing: const Icon(Icons.more_horiz),
    );
  }
}
