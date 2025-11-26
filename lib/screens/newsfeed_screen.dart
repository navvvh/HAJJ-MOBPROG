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
          profileImageUrl: 'https://i.pravatar.cc/150?img=3',
          postImageUrl: '',
        ),
        NewsFeedCard(
          userName: 'Roben Juanatas',
          postContent: 'Kicking off the holiday season with ICPep-NCR!',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
          profileImageUrl: 'https://i.pravatar.cc/150?img=7',
          // Roben uses the default form image asset
          postImageUrl: 'assets/images/owl.jpg',
        ),
        NewsFeedCard(
          userName: 'Anna Santos',
          postContent: 'Nakita ko ang magandang view today.',
          numOfLikes: 45,
          hasImage: false,
          date: 'November 15',
          profileImageUrl: 'https://i.pravatar.cc/150?img=12',
          postImageUrl: '',
        ),
      ],
    );
  }
}