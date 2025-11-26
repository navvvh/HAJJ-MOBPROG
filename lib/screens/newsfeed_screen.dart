import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: const [
        NewsFeedCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta! Ito ang unang post ko.',
          numOfLikes: 100,
          hasImage: false,
          date: 'October 11',
          profileImageUrl: 'https://wallpapers.com/images/hd/american-singer-billie-eilish-4k-6s9eb8jjx718qyuv.jpg',
          postImageUrl: '',
        ),
        NewsFeedCard(
          userName: 'Roben Juanatas',
          postContent: 'Kicking off the holiday season with ICPep-NCR!',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
          profileImageUrl: 'https://tse1.explicit.bing.net/th/id/OIP.7DmRT44lcOX7_-4W1LKRxAHaFA?w=850&h=575&rs=1&pid=ImgDetMain&o=7&rm=3',
          postImageUrl: 'assets/images/owl.jpg',
        ),
        NewsFeedCard(
          userName: 'Ariana Grande Santos',
          postContent: 'Ariana WHOOOOOOOOOOOOOOO.',
          numOfLikes: 45,
          hasImage: false,
          date: 'November 15',
          profileImageUrl: 'https://www.nme.com/wp-content/uploads/2024/11/Ariana-Grande.-CREDIT_-Neil-Mockford_WireImage.jpg',
          postImageUrl: 'https://i.ytimg.com/vi/ck7SlZQMZMc/oardefault.jpg?sqp=-oaymwEkCJUDENAFSFqQAgHyq4qpAxMIARUAAAAAJQAAyEI9AICiQ3gB&rs=AOn4CLDquYFbgRHrNAzkeMe5ZWpDirb39w',
        ),
      ],
    );
  }
}