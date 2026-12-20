import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? assetImage;
  final String? avatarImage;
  final String? avatarUrl;
  final bool showAvatar;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.imageUrl,
    this.assetImage,
    this.avatarImage,
    this.avatarUrl,
    this.showAvatar = true,
    required this.date,
  });

  Widget _buildPostImage() {
    if (assetImage != null && assetImage!.isNotEmpty) {
      return Image.asset(
        assetImage!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _fallbackImage(),
      );
    }

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _fallbackImage(),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _fallbackImage() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported, size: 48),
    );
  }

  Widget _buildAvatar() {
    final size = ScreenUtil().setSp(36);
    final fallback = Icon(
      Icons.person,
      size: ScreenUtil().setSp(24),
      color: fbPrimary,
    );
    final asset = avatarImage;
    final network = avatarUrl;

    if (asset != null && asset.isNotEmpty) {
      return ClipOval(
        child: Image.asset(
          asset,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => fallback,
        ),
      );
    }

    if (network != null && network.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          network,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => fallback,
        ),
      );
    }

    return fallback;
  }

  @override
  Widget build(BuildContext context) {
    final hasImage =
        (assetImage != null && assetImage!.isNotEmpty) ||
        (imageUrl != null && imageUrl!.isNotEmpty);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (context) => DetailScreen(
              userName: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes,
              assetImage: assetImage,
              imageUrl: imageUrl,
              profileAssetImage: avatarImage,
              profileImageUrl: avatarUrl,
            ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (showAvatar)
                    CircleAvatar(
                      radius: ScreenUtil().setSp(18),
                      backgroundColor: const Color(0xFFE7F3FF),
                      child: _buildAvatar(),
                    ),
                  if (showAvatar) SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(15),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomFont(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              if (hasImage) ...[
                SizedBox(height: ScreenUtil().setHeight(8)),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    height: ScreenUtil().setHeight(180),
                    width: double.infinity,
                    child: _buildPostImage(),
                  ),
                ),
              ],
              SizedBox(height: ScreenUtil().setHeight(5)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.thumb_up, color: fbDarkPrimary),
                    label: CustomFont(
                      text: numOfLikes.toString(),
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
              const _PostComments(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PostComments extends StatefulWidget {
  const _PostComments();

  @override
  State<_PostComments> createState() => _PostCommentsState();
}

class _PostCommentsState extends State<_PostComments> {
  final TextEditingController _commentController = TextEditingController();
  final List<String> _comments = [];
  bool _showComments = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitComment(String value) {
    final comment = value.trim();
    if (comment.isEmpty) return;

    setState(() {
      _comments.add(comment);
      _showComments = true;
    });
    _commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.person,
                color: fbDarkPrimary,
                size: ScreenUtil().setSp(18),
              ),
              SizedBox(width: ScreenUtil().setWidth(8)),
              Expanded(
                child: TextField(
                  controller: _commentController,
                  onSubmitted: _submitComment,
                  textInputAction: TextInputAction.send,
                  decoration: InputDecoration(
                    hintText: 'Write a comment...',
                    isDense: true,
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(12),
                      vertical: ScreenUtil().setHeight(8),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _showComments = !_showComments;
              });
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: CustomFont(
              text:
                  'View comments${_comments.isEmpty ? '' : ' (${_comments.length})'}',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (_showComments)
            ..._comments.map(
              (comment) => Padding(
                padding: EdgeInsets.only(
                  left: ScreenUtil().setWidth(28),
                  bottom: ScreenUtil().setHeight(4),
                ),
                child: CustomFont(
                  text: comment,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
