import 'package:flutter/material.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notificationData = [
      {
        'name': 'Vhanh Macaraig',
        'notifMessage': 'post',
        'date': 'October 11',
        'likes': 100,
        'profileImage': "",
        'postImage': '',
      },
      {
        'name': 'vvmovlue',
        'notifMessage': 'pokemon',
        'date': 'October 11',
        'likes': 10,
        'profileImage': "",
        'postImage': '',
      },
      {
        'name': 'Donald Trump',
        'notifMessage': 'liked your post.',
        'postContent': 'Malupiton HAHAHAHAHHAA!',
        'date': 'October 11',
        'likes': 100,
        'profileImage':
            "https://encrypted-tbn1.gstatic.com/licensed-image?q=tbn:ANd9GcTu-GSY_bXjggu92Go8I0Od4bEoIE-RnSuaCRmN5xcL4lfSDQI169Wyg5hK0VegSLUJjpqlG47veDZ33C0",
        'postImage':
            "https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51",
      },
      {
        'name': 'Billie eilish',
        'notifMessage': 'commented on your photo.',
        'postContent': 'billie mamosa?',
        'date': 'December 20',
        'likes': 200,
        'profileImage':
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s",
        'postImage':
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSc04yA9rpQlwyAs2kV3i9DvprM4WACVUXYIA&s",
      },
      {
        'name': 'Ariana Grande Constio',
        'notifMessage': 'shared your post.',
        'postContent': 'ka pagod mag Side-to-Side!',
        'date': 'November 28',
        'likes': 150,
        'profileImage':
            "https://assets.vogue.com/photos/69022417bcffe9126391ad61/master/w_2560%2Cc_limit/GettyImages-2151811666.jpg",
        'postImage':
            "https://assets.teenvogue.com/photos/57c487ca04d812ec75697360/master/w_500,h_498,c_limit/Ariana%20Guess%20Tout.png",
      },
    ];

    return Scaffold(
      body: ListView.builder(
        itemCount: notificationData.length,
        itemBuilder: (context, index) {
          final item = notificationData[index];
          return notif.CustomInformation(
            name: item['name'],
            post: item['date'],
            description: item['notifMessage'],
            date: item['date'],
            numOfLikes: item['likes'],
            profileImageUrl: item['profileImage'],
            imageUrl: item['postImage'],
            atProfile: false,
          );
        },
      ),
    );
  }
}
