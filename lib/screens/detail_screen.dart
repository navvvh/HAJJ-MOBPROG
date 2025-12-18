import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatelessWidget{
  final String userName;
  final String postContent;
  final String date;
  int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomFont(
          text: userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black),
        ),
        body: Container (
          color: Colors.white,
          height: ScreenUtil().screenHeight,
          child: SingleChildScrollView(
            child: Column (
              children: [
                (imageUrl == '')
                  ? SizedBox(
                    height: ScreenUtil().setHeight(0),
                  )
                : Image.network(imageUrl),
                SizedBox(
                  height: ScreenUtil().setHeight(20),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal:ScreenUtil().setWidth(20)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      (profileImageUrl == '')
                      ? const Icon(Icons.person)
                      : CircleAvatar(
                        radius: ScreenUtil().setSp(25),
                        backgroundImage: NetworlingImage(profileImageUrl),
                      ),
                      SizedBox(
                        width: ScreenUtil().setWidth(10),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomFont(text: userName, fontSize: ScreenUtil().setSp(20), color: Colors.black, fontWeight: FontWeight.bold,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomFont(text: date, fontSize: ScreenUtil().setSp(15), color: Colors.grey,
                              ),
                            SizedBox (
                              width: ScreenUtil().setSp(3),
                            ),
                            Icon(
                              Icons.public,

                              
                              
                            )
                            ],
                          )
                        ],
                      )
                    ],
                  )
                )
              ]
            )
          )
        )
      );
  }
}