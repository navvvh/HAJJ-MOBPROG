import 'package:flutter/material.dart';
import '../widgets/custom_info.dart' as notif;

final List<Map<String, String>> notificationData = const [
  {'name': 'Cyrus Robles', 'post': '1 min ago', 'description': 'liked your post.'},
  {'name': 'Roben Juanatas', 'post': '3 hours ago', 'description': 'commented on your photo.'},
  {'name': 'Ariana Grande Constio', 'post': 'December 6', 'description': 'reacted to your story.'},
  {'name': 'Billie Batumbakal', 'post': 'Yesterday', 'description': 'shared your profile.'},
  {'name': 'Erik Santos', 'post': 'December 4', 'description': 'sent you a friend request.'},
  {'name': 'Kyle Atschara', 'post': '3 days ago', 'description': 'posted a new photo.'},
  {'name': 'Sarah Gironimone', 'post': 'November 30', 'description': 'invited you to a group.'},
  {'name': 'Kevin Fulgencio', 'post': 'November 25', 'description': 'tagged you in a post.'},
  {'name': 'Lisa kuto', 'post': '2 weeks ago', 'description': 'is now following you.'},
  {'name': 'Merge.It', 'post': 'Last month', 'description': 'approved your post.'},
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: notificationData.length,
        itemBuilder: (context, index) {
          final notification = notificationData[index];
          return notif.AppNotification(
            name: notification['name']!,
            post: notification['post']!,
            description: notification['description']!,
            date: notification['post']!,
            numOfLikes: 0,
          );
        },
      ),
    );
  }
}
