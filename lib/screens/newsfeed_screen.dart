import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Donald Trump',
          postContent: 'Malupiton HAHAHAHAHHAA!',
          numOfLikes: 100,
          date: 'October 11',
          profileImage: "https://encrypted-tbn1.gstatic.com/licensed-image?q=tbn:ANd9GcTu-GSY_bXjggu92Go8I0Od4bEoIE-RnSuaCRmN5xcL4lfSDQI169Wyg5hK0VegSLUJjpqlG47veDZ33C0",
          hasImage: true,
          postImageUrl: "https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51",
        ),
        NewsFeedCard(
          userName: 'Billie eilish',
          postContent: 'billie mamosa?',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
          profileImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s",
          postImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSc04yA9rpQlwyAs2kV3i9DvprM4WACVUXYIA&s",
        ),

        NewsFeedCard(
          userName: 'Ariana Grande Constio',
          postContent: 'ka pagod mag Side-to-Side!',
          numOfLikes: 150,
          hasImage: true,
          date: 'November 28',
          profileImage: "https://assets.vogue.com/photos/69022417bcffe9126391ad61/master/w_2560%2Cc_limit/GettyImages-2151811666.jpg",
          postImageUrl: "https://assets.teenvogue.com/photos/57c487ca04d812ec75697360/master/w_500,h_498,c_limit/Ariana%20Guess%20Tout.png",
        ),

        NewsFeedCard(
          userName: 'Rishaye Melad',
          postContent: 'Ako na i2 eh',
          numOfLikes: 150,
          hasImage: true,
          date: 'November 28',
          profileImage: "https://assets.vogue.com/photos/69022417bcffe9126391ad61/master/w_2560%2Cc_limit/GettyImages-2151811666.jpg",
          postImageUrl: "",
        ),

        NewsFeedCard(
          userName: 'Pokemon',
          postContent: 'HELLO PO!!!!!!!!',
          numOfLikes: 150,
          
          hasImage: false,
          date: 'November 28',
          profileImage: "https://assets.vogue.com/photos/69022417bcffe9126391ad61/master/w_2560%2Cc_limit/GettyImages-2151811666.jpg",
          postImageUrl: "",
        ),
      ],
      
    );
  }
}