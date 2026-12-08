import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart';
import '../widgets/custom_font.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  String _getAppBarTitle(int index) {
    switch (index) {
      case 1:
        return 'Notifications';
      case 2:
        return 'Profile';
      case 0:
      default:
        return 'Peysbok'; 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: fbTextColorWhite,
        elevation: 2,
        title: CustomFont(
          text: _getAppBarTitle(_selectedIndex),
          fontSize: ScreenUtil().setSp(25),
          color: fbPrimary,
          fontFamily: 'Klavika',
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: <Widget>[
          NewsFeedScreen(),
          const NotificationScreen(),
          _buildProfileView(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false, // selected item
        showUnselectedLabels: false, // unselected item
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        selectedItemColor: fbPrimary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  Widget _buildProfileView() {
    return ListView(
      children: [
        Container(
          height: ScreenUtil().setHeight(120),
          color: const Color(0xFFE7F3FF),
          alignment: Alignment.bottomCenter,
          child: Transform.translate(
            offset: Offset(0, ScreenUtil().setHeight(35)),
            child: CircleAvatar(
              radius: ScreenUtil().setSp(42),
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: ScreenUtil().setSp(38),
                backgroundColor: fbLightPrimary,
                backgroundImage: const AssetImage('assets/images/damby.jpeg'),
              ),
            ),
          ),
        ),
        SizedBox(height: ScreenUtil().setHeight(48)),
        CustomFont(
          text: 'Damby',
          fontSize: ScreenUtil().setSp(22),
          color: Colors.black,
          fontWeight: FontWeight.bold,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: ScreenUtil().setHeight(6)),
        CustomFont(
          text: 'Mobile App Development Student',
          fontSize: ScreenUtil().setSp(14),
          color: Colors.grey,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: ScreenUtil().setHeight(24)),
        const Divider(height: 1),
        ListTile(
          leading: const Icon(Icons.grid_view, color: fbPrimary),
          title: CustomFont(
            text: 'Posts',
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
          ),
          trailing: const Icon(Icons.chevron_right),
        ),
        const Divider(height: 1),
        ListTile(
          leading: const Icon(Icons.photo_library, color: fbPrimary),
          title: CustomFont(
            text: 'Photos',
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
          ),
          trailing: const Icon(Icons.chevron_right),
        ),
        const Divider(height: 1),
      ],
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}