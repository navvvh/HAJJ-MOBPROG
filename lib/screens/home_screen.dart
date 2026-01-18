import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:macaraig_mobprog/screens/profile_screen.dart';
import '../widgets/constants.dart';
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
  String _currentUser = ''; 

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is String) {
      _currentUser = args;
    }
  }

  List<Widget> get _screens => [
    const NewsFeedScreen(), 
    const NotificationScreen(), 
    ProfileScreen(username: _currentUser), 
  ];

  final PageController _pageController = PageController(); 

  String getAppBarTitle() { 
    switch (_selectedIndex) {
      case 0:
        return 'Hajjima'; 
      case 1:
        return 'Notifications'; 
      case 2:
        return _currentUser.isNotEmpty ? _currentUser : 'Profile'; 
      default:
        return 'Hajjima'; 
    }
  }

  Color getTitleColor() { 
    return _selectedIndex == 0 || _selectedIndex == 1 ? FB_PRIMARY : Colors.black; 
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value; 
    });
    _pageController.jumpToPage(value); 
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        shadowColor: FB_TEXT_COLOR_PRIMARY, 
        elevation: 2,
        title: CustomFont(
          text: getAppBarTitle(), 
          fontSize: ScreenUtil().setSp(25),
          color: getTitleColor(), 
          fontFamily: 'Klavika',
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: _screens, 
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page; 
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false, 
        showUnselectedLabels: false, 
        onTap: _onTappedBar, 
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: FB_PRIMARY, 
        currentIndex: _selectedIndex, 
      ),
    );
  }
}