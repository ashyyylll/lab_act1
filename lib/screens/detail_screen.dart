import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? assetImage;
  final String? profileImageUrl;
  final String? profileAssetImage;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.assetImage,
    this.profileImageUrl,
    this.profileAssetImage,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numOfLikes = widget.numOfLikes;

  Widget _buildPostImage() {
    if (widget.assetImage != null && widget.assetImage!.isNotEmpty) {
      return Image.asset(
        widget.assetImage!,
        height: ScreenUtil().setHeight(280),
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _imageFallback(),
      );
    }

    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      return Image.network(
        widget.imageUrl!,
        height: ScreenUtil().setHeight(280),
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _imageFallback(),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _imageFallback() {
    return Container(
      height: ScreenUtil().setHeight(280),
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported, size: 48),
    );
  }

  Widget _buildAvatar() {
    if (widget.profileAssetImage != null &&
        widget.profileAssetImage!.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: fbLightPrimary,
        child: ClipOval(
          child: Image.asset(
            widget.profileAssetImage!,
            width: ScreenUtil().setSp(40),
            height: ScreenUtil().setSp(40),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.white),
          ),
        ),
      );
    }

    if (widget.profileImageUrl != null && widget.profileImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: fbLightPrimary,
        child: ClipOval(
          child: Image.network(
            widget.profileImageUrl!,
            width: ScreenUtil().setSp(40),
            height: ScreenUtil().setSp(40),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.white),
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(20),
      backgroundColor: fbLightPrimary,
      child: const Icon(Icons.person, color: Colors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasPostImage =
        (widget.assetImage != null && widget.assetImage!.isNotEmpty) ||
        (widget.imageUrl != null && widget.imageUrl!.isNotEmpty);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: Container(
        color: Colors.white,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hasPostImage) _buildPostImage(),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(16),
                ),
                child: Row(
                  children: [
                    _buildAvatar(),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomFont(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(17),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              CustomFont(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(13),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(4)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(14),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  ScreenUtil().setWidth(16),
                  ScreenUtil().setHeight(14),
                  ScreenUtil().setWidth(16),
                  ScreenUtil().setHeight(24),
                ),
                child: CustomFont(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                ),
              ),
              const Divider(),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _numOfLikes++;
                        });
                      },
                      icon: const Icon(Icons.thumb_up, color: fbDarkPrimary),
                      label: CustomFont(
                        text: _numOfLikes == 0 ? 'Like' : '$_numOfLikes',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.comment, color: fbDarkPrimary),
                      label: CustomFont(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: fbDarkPrimary),
                      label: CustomFont(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
