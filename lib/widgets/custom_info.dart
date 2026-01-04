import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String date;
  final int numOfLikes;
  final String profileImageUrl;
  final String imageUrl;
  final bool atProfile;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    required this.numOfLikes,
    this.profileImageUrl = '',
    this.imageUrl = '',
    this.atProfile = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (!atProfile) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(
            username: name, postContent: description, date: date, numOfLikes: numOfLikes, imageUrl: imageUrl, profileImageUrl: profileImageUrl,
          )));
        }
      },
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(12)),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey[300],
              backgroundImage: profileImageUrl.isNotEmpty ? NetworkImage(profileImageUrl) : null,
              child: profileImageUrl.isEmpty ? const Icon(Icons.person, color: Colors.white) : null,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(text: name, fontWeight: FontWeight.bold, fontSize: ScreenUtil().setSp(14), color: Colors.black),
                  CustomFont(text: description, fontSize: ScreenUtil().setSp(13), color: Colors.black),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}