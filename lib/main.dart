import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// screens
import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';

void main() {
  runApp(const RoblesFacebook());
}

class RoblesFacebook extends StatelessWidget {
  const RoblesFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Replication',
          color: Colors.white,
          initialRoute: '/login',
          routes: {
            '/home': (context) => const HomeScreen(),
            '/detail': (context) => const DetailScreen(
                  username: '',
                  postContent: '',
                  date: '',
            ),
            '/login': (context) => const LoginScreen(),
            '/register': (context) => const RegisterScreen(),
          },
        );
      },
    );
  }
}
