import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_font.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const String profileName = 'Damby';
  static const int followers = 1280;
  static const int following = 342;

  final List<String> photos = ['assets/images/damby.jpeg'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: ScreenUtil().setHeight(310),
          child: Column(
            children: [
              SizedBox(
                height: ScreenUtil().setHeight(120),
                child: Stack(
                  fit: StackFit.expand,
                  clipBehavior: Clip.none,
                  children: [
                    Image.asset('assets/images/damby.jpeg', fit: BoxFit.cover),
                    const ColoredBox(color: Color(0x180167F8)),
                    Positioned(
                      bottom: -ScreenUtil().setHeight(35),
                      left: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: ScreenUtil().setSp(42),
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: ScreenUtil().setSp(38),
                          backgroundColor: fbLightPrimary,
                          backgroundImage: const AssetImage(
                            'assets/images/damby.jpeg',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(48)),
              CustomFont(
                text: profileName,
                fontSize: ScreenUtil().setSp(22),
                color: Colors.black,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ScreenUtil().setHeight(4)),
              CustomFont(
                text: 'Mobile App Development Student',
                fontSize: ScreenUtil().setSp(14),
                color: Colors.grey,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _profileStat('$followers', 'Followers'),
                  SizedBox(width: ScreenUtil().setWidth(24)),
                  _profileStat('$following', 'Following'),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomButton(text: 'Follow', onPressed: () {}),
                  SizedBox(width: ScreenUtil().setWidth(8)),
                  CustomButton(
                    text: 'Message',
                    outlined: true,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        TabBar(
          controller: _tabController,
          labelColor: fbPrimary,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'Posts'),
            Tab(text: 'About'),
            Tab(text: 'Photos'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              ListView(
                children: const [
                  PostCard(
                    userName: profileName,
                    postContent: 'My profile post.',
                    date: 'December 11, 2026',
                    numOfLikes: 120,
                    assetImage: 'assets/images/damby.jpeg',
                    avatarImage: 'assets/images/damby.jpeg',
                  ),
                ],
              ),
              _buildAboutTab(),
              _buildPhotosTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _profileStat(String value, String label) {
    return Column(
      children: [
        CustomFont(
          text: value,
          fontSize: ScreenUtil().setSp(16),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        CustomFont(
          text: label,
          fontSize: ScreenUtil().setSp(12),
          color: Colors.grey,
        ),
      ],
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(ScreenUtil().setSp(16)),
      children: const [
        ListTile(
          leading: Icon(Icons.school, color: fbPrimary),
          title: Text('Mobile App Development Student'),
        ),
        ListTile(
          leading: Icon(Icons.location_on, color: fbPrimary),
          title: Text('National University'),
        ),
        ListTile(
          leading: Icon(Icons.favorite, color: fbPrimary),
          title: Text('Interested in technology, programming, and design'),
        ),
      ],
    );
  }

  Widget _buildPhotosTab() {
    final gridItems = photos.isEmpty ? const <String>[''] : photos;

    return GridView.builder(
      padding: EdgeInsets.all(ScreenUtil().setSp(8)),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemCount: gridItems.length,
      itemBuilder: (context, index) {
        final photo = gridItems[index];
        if (photo.isEmpty) {
          return Container(
            color: Colors.grey.shade200,
            child: const Icon(Icons.photo, size: 40, color: Colors.grey),
          );
        }
        return Image.asset(
          photo,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: Colors.grey.shade200,
            child: const Icon(Icons.image_not_supported),
          ),
        );
      },
    );
  }
}
