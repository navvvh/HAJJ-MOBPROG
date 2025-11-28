import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '/screens/home_screen.dart' as home;

void main() => runApp(const RoblesFacebook());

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
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => Scaffold(
              appBar: AppBar(title: const Text('Newsfeed')),
              body: const Center(child: Text('Newsfeed')),
            ),
            '/home': (context) => const home.HomeScreen(),
          },
        );
      },
    );
  }
}