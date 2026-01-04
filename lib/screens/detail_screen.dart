import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String username;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.username,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int currentLikes;

  @override
  void initState() {
    super.initState();
    currentLikes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: CustomFont(
          text: widget.username, 
          fontSize: ScreenUtil().setSp(18), 
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (widget.imageUrl.isNotEmpty) 
              Image.network(widget.imageUrl, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setSp(15)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: widget.profileImageUrl.isNotEmpty 
                            ? NetworkImage(widget.profileImageUrl) 
                            : null,
                        child: widget.profileImageUrl.isEmpty ? const Icon(Icons.person) : null,
                      ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomFont(text: widget.username, fontWeight: FontWeight.bold, fontSize: ScreenUtil().setSp(16), color: FB_DARK_PRIMARY),
                          CustomFont(text: widget.date, fontSize: ScreenUtil().setSp(12), color: FB_DARK_PRIMARY),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  CustomFont(text: widget.postContent, fontSize: ScreenUtil().setSp(16), color: FB_DARK_PRIMARY),
                  const Divider(height: 30),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton.icon(
                        onPressed: () => setState(() => currentLikes++),
                        icon: const Icon(Icons.thumb_up_alt_outlined, color: FB_DARK_PRIMARY),
                        label: CustomFont(text: currentLikes.toString(), fontSize: ScreenUtil().setSp(14), color: FB_DARK_PRIMARY),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.chat_bubble_outline, color: FB_DARK_PRIMARY),
                        label: CustomFont(text: "Comment", fontSize: ScreenUtil().setSp(14), color: FB_DARK_PRIMARY),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                        label: CustomFont(text: "Share", fontSize: ScreenUtil().setSp(14), color: FB_DARK_PRIMARY),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}