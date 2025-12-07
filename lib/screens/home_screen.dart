import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
  
  final List<Widget> _screens = const <Widget>[
    NewsFeedScreen(), 
    NotificationScreen(), 
  ];

  final PageController _pageController = PageController(); 

  
  String getAppBarTitle() { 
    switch (_selectedIndex) {
      case 0:
        return 'facebook'; 
      case 1:
        return 'Notifications';
      default:
        return 'Hajjima'; 
    }
  }

  Color getTitleColor() {
    return _selectedIndex == 0 ? FB_PRIMARY : Colors.black; 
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
        ],
        selectedItemColor: FB_PRIMARY, 
        currentIndex: _selectedIndex,
      ),
    );
  }
}