import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_dialog.dart';

class ProfileScreen extends StatefulWidget {
  final String? username;
  const ProfileScreen({super.key, this.username});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int followers = 350;
  int following = 400;

  final String defaultName = 'Vhan Hajj A. Macaraig';
  final String location = 'Bualakan, Bulacan Philippines';
  final String bio = 'Parasayu ang laban na 2';

  
  final List<String> gridImages = [
    'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
    'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
    'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
  ];

  final List<Map<String, dynamic>> profilePosts = const [
    {
      'userName': 'Vhan Hajj A. Macaraig',
      'postContent': 'mALUPITONNNNN',
      'date': '4 hours ago',
      'likes': 150,
      'profileImage': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s',
      'postImageUrl': 'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
    },
  ];

  Widget _buildCoverAndProfile() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 180.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            image: const DecorationImage(
              image: CachedNetworkImageProvider(
                "https://assets.vogue.com/photos/69022417bcffe9126391ad61/master/w_2560%2Cc_limit/GettyImages-2151811666.jpg",
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -50.h,
          left: 20.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircleAvatar(
                radius: 55.r,
                backgroundColor: Colors.white,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50.r),
                  child: CachedNetworkImage(
                    imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s",
                    width: 100.w,
                    height: 100.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 15.r,
                  backgroundColor: Colors.grey[300],
                  child: Icon(Icons.camera_alt, size: 16.sp, color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileDetails() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.username ?? defaultName,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22.sp),
          ),
          Text(location, style: TextStyle(fontSize: 14.sp, color: Colors.grey[600])),
          SizedBox(height: 5.h),
          Text(bio, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        GestureDetector(
          child: Image.network(
            gridImages[0],
            scale: 10,
            fit: BoxFit.cover,
          ),
          onTap: () => customShowImageDialog(context, imageUrl: gridImages[0]),
        ),
        GestureDetector(
          onTap: () => customShowImageDialog(context, imageUrl: gridImages[1]),
          child: Container(
            padding: const EdgeInsets.all(1),
            child: Image.network(
              gridImages[1],
              fit: BoxFit.cover,
            ),
          ),
        ),
        GestureDetector(
          onTap: () => customShowImageDialog(context, imageUrl: gridImages[2]),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.teal[200],
              image: DecorationImage(
                image: NetworkImage(gridImages[2]),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCoverAndProfile(),
                  SizedBox(height: 60.h),
                  _buildProfileDetails(),
                  Padding(
                    padding: EdgeInsets.all(10.w),
                    child: Row(
                      children: [
                        Expanded(child: CustomButton(buttonName: 'Follow', outlineColor: const Color.fromARGB(255, 242, 24, 24), fontColor: Colors.white, onPressed: () {})),
                        SizedBox(width: 10.w),
                        Expanded(child: CustomButton(buttonName: 'Message', buttonType: 'outlined', outlineColor: Colors.grey, fontColor: Colors.black, onPressed: () {})),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverAppBarDelegate(
                TabBar(
                  indicatorColor: const Color.fromARGB(255, 242, 24, 24),
                  labelColor: Colors.black,
                  tabs: const [Tab(text: 'Posts'), Tab(text: 'About'), Tab(text: 'Photos')],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              ListView.builder(
                itemCount: profilePosts.length,
                itemBuilder: (context, index) => PostCard(
                  userName: profilePosts[index]['userName'],
                  postContent: profilePosts[index]['postContent'],
                  date: profilePosts[index]['date'],
                  numOfLikes: profilePosts[index]['likes'],
                  profileImageUrl: profilePosts[index]['profileImage'],
                  imageUrl: profilePosts[index]['postImageUrl'],
                ),
              ),
              const Center(child: Text("About Section")),
              _photos(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);
  final TabBar _tabBar;
  @override double get minExtent => _tabBar.preferredSize.height;
  @override double get maxExtent => _tabBar.preferredSize.height;
  @override Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => Container(color: Colors.white, child: _tabBar);
  @override bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}