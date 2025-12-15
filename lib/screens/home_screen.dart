import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:macaraig_mobprog/screens/profile_screen.dart';
import '../widgets/constants.dart';
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart'; 
import '../widgets/custom_font.dart';
import '../screens/profile_screen.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; 
  
  final List<Widget> _screens = const <Widget>[
    NewsFeedScreen(), 
    NotificationScreen(), // nag add ako ng notif page
    const ProfileScreen(),
  ];

  final PageController _pageController = PageController(); 

  
  String getAppBarTitle() { //enhancement 2?
    switch (_selectedIndex) {
      case 0:
        return 'Hajjima'; // enchancement 4
      case 1:
        return 'Notifications'; 
      case 2:
        return 'Vhan Hajj Macaraig'; 
      default:
        return 'Hajjima'; 
    }
  }

  Color getTitleColor() { //color nung appbar title, home and notif
    return _selectedIndex == 0 || _selectedIndex == 1 ? FB_PRIMARY : Colors.black; 
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value; //color change sa appbar title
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
    return Scaffold( // ginamit ko ung scaffold para sa appbar at bottomnavbar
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
        children: _screens, // nsf & notif
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page; // para mag change din ung icon pag nag swipe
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
        currentIndex: _selectedIndex, // para malaman kung anong icon ang naka select
      ),
    );
  }
}