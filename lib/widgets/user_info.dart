import 'package:flutter/material.dart';
import 'package:flutter_instgram/widgets/custom_text.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({super.key, required this.userImage, required this.followersNumber, required this.followingNumber, required this.postNumber});
  final String userImage;
  final String followersNumber;
  final String followingNumber;
  final String postNumber;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.pinkAccent,
                    Colors.orangeAccent,
                  ],
                ),
              ),
              child: CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(userImage),
              ),
            ),
            SizedBox(width: 20,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: postNumber,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                CustomText(
                  text: "Posts",
                ),
              ],
            ),
            SizedBox(width: 30,),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: followersNumber,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                CustomText(
                  text: "followers",
                ),
              ],
            ),
            SizedBox(width: 20,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: followingNumber,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                CustomText(
                  text: "following",
                ),
              ],
            ),
          ],
        ),

      ],
    );
  }
}
