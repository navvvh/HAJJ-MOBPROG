import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/constants.dart'; 
import '../widgets/custom_font.dart'; 

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;
  final String? profileImage; // new
  final String? postImageUrl; // new 

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.hasImage = false,
    required this.date,
    this.profileImage, // new
    this.postImageUrl, // new
  });

  
  Widget _buildProfileAvatar({required double radius, required String? imageUrl}) {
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
      child: Icon(Icons.person, color: Colors.white, size: ScreenUtil().setSp(radius)),
    );
  }

  //  post image
  Widget _buildPostImage() {
    if (!hasImage || postImageUrl == null || postImageUrl!.isEmpty) {
      return const SizedBox.shrink();
    }
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(5)),
      child: Image.network(
        postImageUrl!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: ScreenUtil().setHeight(200),
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: const CircularProgressIndicator(),
          );
        },
        errorBuilder: (context, error, stackTrace) => 
            const Placeholder(fallbackHeight: 200, color: Colors.grey),
      ),
    );
  }

  // interaction counts
  Widget _buildInteractionCounts() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(5)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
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
          // Iba pang counts 
          CustomFont(
            text: '$numOfComments comments • $numOfShares shares',
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }

  // Helper function for action buttons
  Widget _buildActionButtons() {
    final buttonStyle = TextButton.styleFrom(
      foregroundColor: Colors.grey[700],
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(5)),
    );

    Widget buildActionButton(IconData icon, String label) {
      return Expanded( 
        child: TextButton.icon(
          onPressed: () {},
          style: buttonStyle,
          icon: Icon(
            icon,
            color: Colors.grey[700]!,
            size: ScreenUtil().setSp(20),
          ),
          label: CustomFont(
            text: label,
            fontSize: ScreenUtil().setSp(13),
            color: Colors.grey[700]!,
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        buildActionButton(Icons.thumb_up_alt_outlined, 'Like'),
        buildActionButton(Icons.comment_outlined, 'Comment'),
        buildActionButton(Icons.share_outlined, 'Share'),
      ],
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
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildProfileAvatar(radius: 15, imageUrl: profileImage), 
                SizedBox(width: ScreenUtil().setWidth(10)),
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
                      children: [
                        CustomFont(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(Icons.public, color: Colors.grey, size: ScreenUtil().setSp(15)),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            
            SizedBox(height: ScreenUtil().setHeight(5)),
            
            
            CustomFont(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            
            SizedBox(height: ScreenUtil().setHeight(5)),
            
            
            _buildPostImage(),
            
            SizedBox(height: ScreenUtil().setHeight(10)),
            
            
            _buildInteractionCounts(),
            
            Divider(height: ScreenUtil().setHeight(20)),
            
            
            _buildActionButtons(),
            
            Divider(height: ScreenUtil().setHeight(10)),
            
            
            Row(
              children: [
                _buildProfileAvatar(radius: 12, imageUrl: profileImage), 
                SizedBox(width: ScreenUtil().setWidth(8)),
                
                Expanded( 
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
                Icon(Icons.send, color: Colors.grey, size: ScreenUtil().setSp(20)),
              ],
            ),
            
            SizedBox(height: ScreenUtil().setHeight(10)),
           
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