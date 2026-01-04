import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';

import 'custom_font.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              username: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl,
              profileImageUrl: profileImageUrl,
            ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(5), horizontal: 0),
        elevation: 0.5,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero), 
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(20),
                    backgroundImage: profileImageUrl.isNotEmpty ? NetworkImage(profileImageUrl) : null,
                    child: profileImageUrl.isEmpty ? const Icon(Icons.person) : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(text: userName, fontWeight: FontWeight.bold, fontSize: ScreenUtil().setSp(15), color: Colors.black),
                      CustomFont(text: date, fontSize: ScreenUtil().setSp(12), color: Colors.grey),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),
              
              Padding(
                padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(10)),
                child: CustomFont(text: postContent, fontSize: ScreenUtil().setSp(14), color: Colors.black),
              ),
          
              if (imageUrl.isNotEmpty)
                Container(
                  constraints: BoxConstraints(maxHeight: ScreenUtil().setHeight(300)),
                  width: double.infinity,
                  child: Image.network(imageUrl, fit: BoxFit.cover),
                ),
              const Divider(),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(Icons.thumb_up_off_alt, "$numOfLikes"),
                  _buildActionButton(Icons.chat_bubble_outline, "Comment"),
                  _buildActionButton(Icons.redo, "Share"),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: ScreenUtil().setSp(18), color: Colors.grey[700]),
        SizedBox(width: ScreenUtil().setWidth(5)),
        CustomFont(text: label, fontSize: ScreenUtil().setSp(12), color: Colors.grey[700]!),
      ],
    );
  }
}