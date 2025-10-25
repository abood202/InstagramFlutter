import 'package:flutter/material.dart';
import 'package:flutter_instgram/widgets/custom_text.dart';

class CategoryInfo extends StatelessWidget {
  const CategoryInfo({super.key, required this.img, required this.category});
  final List img;
  final String category;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: category),
            SizedBox(height: 9,),
            Row(
              children: [
                Transform.rotate(
                  angle: -10,
                  child: Icon(Icons.link),
                ),
                SizedBox(width: 9,),
                CustomText(
                  text: "https://aflsajlfjs.com",
                  fontWeight: FontWeight.w600,
                )
              ],
            ),
            SizedBox(height: 20,),

            Row(
              children: [
                //غير مفهومة نهائيا
                SizedBox(
                  height: 40,
                  width: (img.length * 27) + 10,
                  child: Stack(
                    children: [
                      for(int i = 0; i < img.length; i++)
                        Positioned(
                          left: i * 22,
                            child: CircleAvatar(
                              backgroundColor: Colors.black,
                              radius: 20,
                              child: CircleAvatar(
                                radius: 19,
                                backgroundImage: NetworkImage(img[i]),
                              ),
                            ),
                        ),
                    ],
                  ),
                ),

                SizedBox(
                  width: 300,
                  child: CustomText(
                    text: "Followed by 42sdef, asdwed147, as14w and messi",
                    fontWeight: FontWeight.bold,
                    maxLines: 2,
                  ),
                ),
              ],
            )
          ],
        ),



      ],
    );
  }
}
