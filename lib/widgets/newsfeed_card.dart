import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import './constants.dart';
import 'custom_font.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String profileImageUrl;
  final String postImageUrl;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    required this.profileImageUrl,
    required this.postImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // user row
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(18),
                  backgroundImage: (profileImageUrl.isNotEmpty)
                      ? NetworkImage(profileImageUrl)
                      : AssetImage('assets/images/owl.jpg') as ImageProvider,
                  backgroundColor: Colors.grey[300],
                ),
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
                Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // content
            CustomFont(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // image area (supports asset or network or file)
            hasImage && postImageUrl.isNotEmpty
                ? _buildPostImage(postImageUrl)
                : SizedBox(height: ScreenUtil().setHeight(1)),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // like/comment/share row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _LikeButton(
                  likeCount: numOfLikes,
                  onPressed: () {
                    // like action placeholder
                  },
                ),
                _CommentButton(
                  onPressed: () {
                    // comment action placeholder
                  },
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                  label: CustomFont(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            // comment input preview
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(13),
                  backgroundImage: (profileImageUrl.isNotEmpty)
                      ? NetworkImage(profileImageUrl)
                      : AssetImage('assets/images/owl.jpg') as ImageProvider,
                  backgroundColor: Colors.grey[300],
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(10)),
                    height: ScreenUtil().setHeight(30),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(ScreenUtil().setSp(10)),
                    ),
                    alignment: Alignment.centerLeft,
                    child: CustomFont(
                      text: 'Write a comment ...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostImage(String pathOrUrl) {
    final double h = ScreenUtil().setHeight(180);
    final borderRadius = BorderRadius.circular(ScreenUtil().setSp(10));

    // asset image (default form)
    if (pathOrUrl.startsWith('assets/')) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: Image.asset(
          pathOrUrl,
          width: double.infinity,
          height: h,
          fit: BoxFit.cover,
        ),
      );
    }

    // network
    if (pathOrUrl.startsWith('http')) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: FadeInImage.assetNetwork(
          placeholder: 'assets/images/owl.jpg',
          image: pathOrUrl,
          width: double.infinity,
          height: h,
          fit: BoxFit.cover,
          imageErrorBuilder: (context, error, stackTrace) => Container(
            color: Colors.grey[300],
            height: h,
            child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
          ),
        ),
      );
    }

    // local file (if ever used)
    final file = File(pathOrUrl);
    if (file.existsSync()) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: Image.file(
          file,
          width: double.infinity,
          height: h,
          fit: BoxFit.cover,
        ),
      );
    }

    // fallback
    return Container(
      height: h,
      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: borderRadius),
      child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
    );
  }
}

// Like button widget
class _LikeButton extends StatelessWidget {
  final int likeCount;
  final VoidCallback onPressed;

  const _LikeButton({required this.likeCount, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
          onPressed: onPressed,
        ),
        CustomFont(
          text: likeCount.toString(),
          fontSize: ScreenUtil().setSp(12),
          color: FB_DARK_PRIMARY,
        ),
      ],
    );
  }
}

// Comment button widget
class _CommentButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _CommentButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
      label: CustomFont(
        text: 'Comment',
        fontSize: ScreenUtil().setSp(12),
        color: FB_DARK_PRIMARY,
      ),
    );
  }
}
