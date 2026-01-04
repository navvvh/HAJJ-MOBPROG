import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_font.dart';
import '../screens/detail_screen.dart';

class AppNotification extends StatelessWidget {
  const AppNotification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    required this.numOfLikes,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.imageUrl = '',
    this.atProfile = false,
  });

  final String name;
  final String post;
  final String description;
  final String date;
  final int numOfLikes;
  final Icon icon;
  final String profileImageUrl;
  final String imageUrl;
  final bool atProfile;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (!atProfile) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                username: name,
                postContent: description,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: profileImageUrl,
              ),
            ),
          );
        }
      },
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            profileImageUrl.isEmpty
                ? icon
                : CircleAvatar(
                    radius: ScreenUtil().setSp(15),
                    backgroundImage: NetworkImage(profileImageUrl),
                  ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: ScreenUtil().setSp(18),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                CustomFont(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.grey,
                ),
                CustomFont(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  fontStyle: FontStyle.italic,
                  color: Colors.black,
                ),
                SizedBox(height: ScreenUtil().setHeight(4)),
                CustomFont(
                  text: date,
                  fontSize: ScreenUtil().setSp(11),
                  color: Colors.grey.shade500,
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
