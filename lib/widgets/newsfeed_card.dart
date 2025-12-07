import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/constants.dart';
import 'custom_font.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? profileImage;
  final String? postImageUrl;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.profileImage,
    this.postImageUrl,
  });

  
  Widget _buildProfileAvatar({required double radius, required String? imageUrl}) {
    // puwede ang imegeurl then if wala default icon lang siya
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(radius),
        backgroundImage: NetworkImage(imageUrl),
        backgroundColor: Colors.grey[300],
      );
    }
    return CircleAvatar(
      radius: ScreenUtil().setSp(radius),
      backgroundColor: Colors.blueGrey,
      child: Icon(Icons.person, size: ScreenUtil().setSp(radius * 1.2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Profile Info enha 2
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildProfileAvatar(radius: 15, imageUrl: profileImage), // Gamitin ang helper function
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomFont(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(
                          width: ScreenUtil().setWidth(3),
                        ),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // Post Content
            CustomFont(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // Post Image enha 1
            hasImage
                ? (postImageUrl != null && postImageUrl!.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(ScreenUtil().setSp(5)),
                        child: Image.network(
                          postImageUrl!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: ScreenUtil().setHeight(200),
                          errorBuilder: (context, error, stackTrace) => const Placeholder(fallbackHeight: 200),
                        ),
                      )
                    : const Placeholder(fallbackHeight: 200))
                : const SizedBox.shrink(), // Gumamit ng SizedBox.shrink kung walang image
            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),
            
            //Likes Count and Action Buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(5)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // for like counts siya saka sa image size?
                  Row(
                    children: [
                      Icon(Icons.thumb_up, color: FB_PRIMARY, size: ScreenUtil().setSp(14)),
                      SizedBox(width: ScreenUtil().setWidth(3)),
                      CustomFont(
                        text: numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  const Spacer(), 
                ],
              ),
            ),
            
            Divider(height: ScreenUtil().setHeight(20)), 
            
            //Action Buttons like,comment,share
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.thumb_up_alt_outlined, 
                    color: Colors.grey[700]!, 
                    size: ScreenUtil().setSp(20),
                  ),
                  label: CustomFont(
                    text: 'Like',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[700]!,
                  ),
                ),
                
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.comment_outlined,
                    color: Colors.grey[700]!,
                    size: ScreenUtil().setSp(20),
                  ),
                  label: CustomFont(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[700]!, 
                  ),
                ),
                
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.share_outlined,
                    color: Colors.grey[700]!, 
                    size: ScreenUtil().setSp(20),
                  ),
                  label: CustomFont(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[700]!, 
                  ),
                ),
              ],
            ),
            
            Divider(height: ScreenUtil().setHeight(10)),
            
            //Comment Input Area 
            Row(
              children: [
                _buildProfileAvatar(radius: 12, imageUrl: profileImage), //parasame sa img ni user
                SizedBox(
                  width: ScreenUtil().setWidth(8),
                ),
                
                Expanded( // Gumamit ng Expanded para mag-fill sa natitirang space
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(10)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(30),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(15)),
                      ),
                    ),
                    child: CustomFont(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey,
                    ),
                  ),
                ),
            
                SizedBox(width: ScreenUtil().setWidth(5)),
                Icon(Icons.send, color: Colors.grey, size: ScreenUtil().setSp(20)), // Placeholder icon
              ],
            ),
            
            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),
           
            CustomFont(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}