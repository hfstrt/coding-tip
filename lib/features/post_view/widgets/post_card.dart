import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/common/widgets/icon/my_icons.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:flutter/material.dart';

// Assuming you have these defined elsewhere, or define them here
const double smallMargin = 8.0;
const double mediumMargin = 16.0;
const double avatarRadius = 24.0;
const double iconSize = 20.0;

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.userTitle,
    this.userAvatarUrl, // Make this nullable if the avatar is optional
    required this.postTime,
    required this.postText,
    this.postImageUrl, // Make this nullable if the image is optional
    this.likesCount = 0,
    this.commentsCount = 0,
    this.repostsCount = 0,
  });

  final String userName;
  final String userTitle;
  final String? userAvatarUrl;
  final String postTime;
  final String postText;
  final String? postImageUrl;
  final int likesCount;
  final int commentsCount;
  final int repostsCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(smallMargin),
      elevation: 1.0,
      shadowColor: ThemeController.instance.isDarkMode ? Colors.white : darkRed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(mediumBorderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Post Header (Avatar, User Info, Time, More Options)
          Padding(
            padding: const EdgeInsets.all(mediumMargin),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: avatarRadius,
                  // Use a placeholder if no URL is provided
                  backgroundImage:
                      userAvatarUrl != null
                          ? NetworkImage(userAvatarUrl!)
                          : null,
                  child:
                      userAvatarUrl == null
                          ? MyIconWidget(
                            icon: Icons.person,
                            iconSize: avatarRadius,
                          ) // Placeholder icon
                          : null,
                ),
                const SizedBox(width: smallMargin),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: AppTextStyles.primaryText(
                          context,
                        ).copyWith(fontSize: largeTextSize),
                      ),
                      Text(
                        userTitle,
                        style: AppTextStyles.secondaryText(
                          context,
                        ).copyWith(fontSize: smallTextSize),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        postTime,
                        style: AppTextStyles.secondaryText(
                          context,
                        ).copyWith(fontSize: smallTextSize),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: MyIconWidget(icon: Icons.more_horiz),
                  onPressed: () {
                    // Handle more options tap
                    print("More options tapped");
                  },
                ),
              ],
            ),
          ),

          // 2. Post Content (Text)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: mediumMargin),
            child: Text(
              postText,
              style: largeText.copyWith(color:ThemeController.instance.isDarkMode ? Colors.white : lightRed),
            ),
          ),
          const SizedBox(height: smallMargin),

          // 3. Post Image (Optional)
          if (postImageUrl != null && postImageUrl!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: smallMargin),
              // Add space above image
              child: Image.network(
                postImageUrl!,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

          // 4. Post Stats (Likes, Comments) - Simplified
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: mediumMargin,
              vertical: smallMargin,
            ),
            child: Row(
              children: [
                if (likesCount > 0)
                  Text(
                    '$likesCount Likes',
                    style: AppTextStyles.secondaryText(context),
                  ),
                if (likesCount > 0 && commentsCount > 0)
                  Text(' • ', style: AppTextStyles.secondaryText(context)),
                if (commentsCount > 0)
                  Text(
                    '$commentsCount Comments',
                    style: AppTextStyles.secondaryText(context),
                  ),
                // Add reposts if needed
              ],
            ),
          ),

          // Divider
          Divider(
            height: 1,
            indent: mediumMargin,
            endIndent: mediumMargin,
            color:
                ThemeController.instance.isDarkMode ? Colors.white70 : darkRed,
          ),

          // 5. Action Buttons (Like, Comment, Repost, Send)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: smallMargin / 2,
              vertical: smallMargin / 2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  context,
                  Icons.thumb_up_outlined,
                  "Like",
                  () {
                    print("Like tapped");
                  },
                ),
                _buildActionButton(
                  context,
                  Icons.comment_outlined,
                  "Comment",
                  () {
                    print("Comment tapped");
                  },
                ),
                _buildActionButton(context, Icons.send_outlined, "Send", () {
                  print("Send tapped");
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for action buttons
  Widget _buildActionButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onPressed,
  ) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: darkRed,
        padding: const EdgeInsets.symmetric(
          horizontal: smallMargin,
          vertical: mediumMargin / 2,
        ),
      ),
      icon: MyIconWidget(icon: icon, iconSize: iconSize),
      label: Text(label, style: AppTextStyles.primaryText(context)),
      onPressed: onPressed,
    );
  }
}
