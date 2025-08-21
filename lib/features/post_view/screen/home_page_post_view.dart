import 'package:coding_tip/features/post_view/widgets/post_card.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:flutter/material.dart';

class HomePagePostView extends StatelessWidget {
  const HomePagePostView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor:ThemeController.instance.isDarkMode ? Colors.black :  Colors.white70,
      body: ListView(
        children: const [

          PostCard(
            userName: "Alex Johnson",
            userTitle: "Sr. Software Engineer at Tech Innovations Inc.",
            userAvatarUrl: "https://randomuser.me/api/portraits/men/75.jpg", // Example random user image
            postTime: "1h ago • Edited",
            postText:
            "Just pushed the final commit for our new feature! 🎉 It's been a marathon, but seeing it all come together is incredibly rewarding. Big thanks to the entire team for their hard work and dedication. #SoftwareDevelopment #TeamWork #FlutterDev",
            postImageUrl: "https://images.unsplash.com/photo-1517694712202-14dd9538aa97?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80", // Example tech image
            likesCount: 152,
            commentsCount: 23,
            repostsCount: 12,
          ),
          PostCard(
            userName: "Maria Garcia",
            userTitle: "UX Designer | Passionate about accessible design",
            userAvatarUrl: "https://randomuser.me/api/portraits/women/44.jpg",
            postTime: "3h ago",
            postText:
            "Had a great discussion today about the future of UI/UX in mobile applications. So many exciting possibilities! What are your thoughts on the next big trend? #UXDesign #MobileApps #FutureTech",
            likesCount: 98,
            commentsCount: 15,
            repostsCount: 5,
          ),
          PostCard(
            userName: "Dev Community",
            userTitle: "Sharing insights and news for developers",
            userAvatarUrl: "https://randomuser.me/api/portraits/men/44.jpg",
            postTime: "1d ago",
            postText:
            "Check out the latest updates in the Flutter framework! Performance improvements, new widgets, and more. Read the full announcement on our blog. #Flutter #CrossPlatform #MobileDevelopment",
            postImageUrl: "https://images.unsplash.com/photo-1517694712202-14dd9538aa97?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80",
            likesCount: 305,
            commentsCount: 45,
            repostsCount: 50,
          ),
        ],
      ),
    );
  }
}
