import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Import added
import '../widgets/custom_font.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../widgets/constants.dart';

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

  final List<Map<String, dynamic>> profilePosts = const [
    {
      'userName': 'Vhan Hajj A. Macaraig',
      'postContent': 'mALUPITONNNNN',
      'date': '4 hours ago',
      'likes': 150,
      'profileImage':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s',
      'postImageUrl':
          'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
    },
    {
      'userName': 'Vhan Hajj A. Macaraig',
      'postContent': 'AMEN',
      'date': '6 days ago',
      'likes': 3,
      'profileImage':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s',
      'postImageUrl':
          'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
    },
    {
      'userName': 'Vhan Hajj A. Macaraig',
      'postContent': 'narito ako',
      'date': '6 days ago',
      'likes': 3,
      'profileImage':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s',
      'postImageUrl': "",
    },
  ];

  final List<String> profilePhotos = const [
    'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSc04yA9rpQlwyAs2kV3i9DvprM4WACVUXYIA&s',
    'https://assets.teenvogue.com/photos/57c487ca04d812ec75697360/master/w_500,h_498,c_limit/Ariana%20Guess%20Tout.png',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS04yA9rpQlwyAs2kV3i9DvprM4WACVUXYIA&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS04yA9rpQlwyAs2kV3i9DvprM4WACVUXYIA&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS04yA9rpQlwyAs2kV3i9DvprM4WACVUXYIA&s',
  ];

  Widget _buildCoverAndProfile() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: ScreenUtil().setHeight(180),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            image: const DecorationImage(
              // Updated to CachedNetworkImageProvider
              image: CachedNetworkImageProvider(
                "https://assets.vogue.com/photos/69022417bcffe9126391ad61/master/w_2560%2Cc_limit/GettyImages-2151811666.jpg",
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -ScreenUtil().setSp(50),
          left: ScreenUtil().setWidth(20),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircleAvatar(
                radius: ScreenUtil().setSp(55),
                backgroundColor: Colors.white,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(ScreenUtil().setSp(50)),
                  child: CachedNetworkImage(
                    // Updated to CachedNetworkImage
                    imageUrl:
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s",
                    width: ScreenUtil().setSp(100),
                    height: ScreenUtil().setSp(100),
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.person),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: ScreenUtil().setSp(15),
                  backgroundColor: Colors.grey[300],
                  child: Icon(
                    Icons.camera_alt,
                    size: ScreenUtil().setSp(16),
                    color: Colors.black,
                  ),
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
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomFont(
            text: widget.username ?? defaultName,
            fontWeight: FontWeight.bold,
            fontSize: ScreenUtil().setSp(22),
            color: Colors.black,
          ),
          SizedBox(height: ScreenUtil().setHeight(5)),
          CustomFont(
            text: location,
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          CustomFont(
            text: bio,
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
      child: Row(
        children: [
          _buildStatItem(followers.toString(), 'Followers'),
          SizedBox(width: ScreenUtil().setWidth(15)),
          _buildStatItem(following.toString(), 'Following'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String count, String label) {
    return Row(
      children: [
        CustomFont(
          text: count,
          fontWeight: FontWeight.bold,
          fontSize: ScreenUtil().setSp(12),
          color: Colors.black,
        ),
        SizedBox(width: ScreenUtil().setWidth(3)),
        CustomFont(
          text: label,
          fontSize: ScreenUtil().setSp(12),
          color: Colors.grey,
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(10)),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              buttonName: 'Follow',
              outlineColor: FB_PRIMARY,
              fontColor: Colors.white,
              onPressed: () {
                setState(() {
                  followers++;
                });
              },
            ),
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: CustomButton(
              buttonName: 'Message',
              buttonType: 'outlined',
              outlineColor: Colors.grey,
              fontColor: Colors.black,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(ScreenUtil().setSp(10)),
      children: [
        CustomFont(
          text: 'Intro',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        SizedBox(height: ScreenUtil().setHeight(10)),
        _buildInfoTile(Icons.work, 'Milk tea owner at Serendipity maawakana'),
        _buildInfoTile(Icons.school, 'Studied at National University'),
        _buildInfoTile(Icons.location_pin, 'Lives in Manila, Philippines'),
        _buildInfoTile(Icons.favorite, 'In a relationship'),
        _buildInfoTile(Icons.schedule, 'Joined January 2022'),
      ],
    );
  }

  Widget _buildInfoTile(IconData icon, String text) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey, size: ScreenUtil().setSp(20)),
      title: CustomFont(
        text: text,
        fontSize: ScreenUtil().setSp(14),
        color: Colors.black,
      ),
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildPhotosTab() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setSp(5)),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: ScreenUtil().setSp(5),
          mainAxisSpacing: ScreenUtil().setSp(5),
        ),
        itemCount: profilePhotos.length,
        itemBuilder: (context, index) {
          return Container(
            color: Colors.grey[300],
            child: CachedNetworkImage(
              // Updated to CachedNetworkImage
              imageUrl: profilePhotos[index],
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPostsTab() {
    return ListView.builder(
      itemCount: profilePosts.length,
      itemBuilder: (context, index) {
        final post = profilePosts[index];
        return PostCard(
          userName: post['userName']!,
          postContent: post['postContent']!,
          date: post['date']!,
          numOfLikes: post['likes'] as int,
          profileImageUrl: post['profileImage']!,
          imageUrl: post['postImageUrl'] ?? "",
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCoverAndProfile(),
                    SizedBox(height: ScreenUtil().setHeight(65)),
                    _buildProfileDetails(),
                    SizedBox(height: ScreenUtil().setHeight(15)),
                    _buildStats(),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    _buildActionButtons(),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                  ],
                ),
              ),
              SliverPersistentHeader(
                delegate: _SliverAppBarDelegate(
                  TabBar(
                    indicatorColor: FB_DARK_PRIMARY,
                    tabs: [
                      Tab(
                        child: CustomFont(
                          text: 'Posts',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                      ),
                      Tab(
                        child: CustomFont(
                          text: 'About',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                      ),
                      Tab(
                        child: CustomFont(
                          text: 'Photos',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                pinned: true,
              ),
            ];
          },
          body: TabBarView(
            children: [_buildPostsTab(), _buildAboutTab(), _buildPhotosTab()],
          ),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);
  final TabBar _tabBar;
  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}
