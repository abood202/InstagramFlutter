import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_instgram/pages/video_page.dart';
import 'package:http/http.dart' as http;
import '../widgets/button_card.dart';
import '../widgets/category_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/user_info.dart';

class User extends StatefulWidget {
  const User({super.key, required this.info});
  final Map info;
  @override
  State<User> createState() => _UserState();
}

class _UserState extends State<User> with SingleTickerProviderStateMixin{
  late TabController _tabController;

  List img = [
    "https://picsum.photos/200/300",
    "https://picsum.photos/200/100",
    "https://picsum.photos/200/200",
  ];

  List followers = [];
  List posts = [];
  List reals = [];


  //get Followers
  Future<void> getFollowers() async{
    final userId = widget.info['id'];
    final uri = "https://instagram-social-api.p.rapidapi.com/v1/followers?username_or_id_or_url=$userId";
    final url = Uri.parse(uri);

    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'e670d84d7fmsh10c4451c5e7c59cp1d3c4ejsnac633b9745dd',
        'x-rapidapi-host': 'instagram-social-api.p.rapidapi.com'
      },
    );

    final json = jsonDecode(response.body) as Map ;
    final result = json['data']['items'] as List;

    setState(() {
      followers = result;
    });
  }

  //getPosts
  Future<void> getPosts() async{
    final userName = widget.info['username'];
    final uri = "https://instagram-social-api.p.rapidapi.com/v1/posts?username_or_id_or_url=$userName";
    final url = Uri.parse(uri);

    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'e670d84d7fmsh10c4451c5e7c59cp1d3c4ejsnac633b9745dd',
        'x-rapidapi-host': 'instagram-social-api.p.rapidapi.com'
      },
    );
    final json = jsonDecode(response.body) as Map ;
    final result = json['data']['items'] as List;

    setState(() {
      posts = result;
    });
  }

  //getReels
  Future<void> getReels() async{
    final userName = widget.info['username'];
    final uri = "https://instagram-social-api.p.rapidapi.com/v1/reels?username_or_id_or_url=$userName";
    final url = Uri.parse(uri);

    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'e670d84d7fmsh10c4451c5e7c59cp1d3c4ejsnac633b9745dd',
        'x-rapidapi-host': 'instagram-social-api.p.rapidapi.com'
      },
    );
    final json = jsonDecode(response.body) as Map ;
    final result = json['data']['items'] as List;

    setState(() {
      reals = result;
    });

  }

  Future<void> getData() async{
    await getFollowers();
    await getPosts();
    await getReels();
  }

  @override
  void initState() {
    getData();
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final info = widget.info;
    final category = info['category'] ?? " - - - - - - ";
    final userName = info['username'] ?? "--- UnKnow ---";
    final userImage = info['profile_pic_url_hd'];
    final followersNumber = info['follower_count'];
    final followingNumber = info['following_count'];
    final mediaCount = info['media_count'];


    return Scaffold(
      appBar: AppBar(
        leadingWidth: 25,
        title: CustomText(
          text: userName ?? "Unknow",
          fontWeight: FontWeight.bold,
        ),
        actions: [
          Icon(Icons.notifications_none),
          SizedBox(width: 20,),
          Icon(Icons.more_horiz),
          SizedBox(width: 20,),
        ],
      ),

      body: Column(
        children: [
          //User details
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height:20),
                //user Info
                UserInfo(
                  userImage: userImage ?? "https://picsum.photos/200/300",
                  followersNumber: followersNumber.toString() ,
                  followingNumber: followingNumber.toString(),
                  postNumber: mediaCount.toString(),
                ),
                SizedBox(height:8),
                //Category Info
                CategoryInfo(
                  img: [
                    followers.isEmpty ? "https://picsum.photos/200/200" : followers[0]['profile_pic_url'],
                    followers.isEmpty ? "https://picsum.photos/200/200" : followers[1]['profile_pic_url'],
                    followers.isEmpty ? "https://picsum.photos/200/200" : followers[2]['profile_pic_url'],
                  ],
                  category: category,
                ),
                SizedBox(height:20),
                // buttonsSection
                ButtonCard(),
              ],
            ),
          ),
          SizedBox(height:30),

          //Tap Bar
          TabBar(
            controller: _tabController,
            unselectedLabelColor: Colors.grey,
            labelColor: Colors.white,
            padding: EdgeInsets.all(3),
            dividerColor: Colors.black,
            labelPadding: EdgeInsets.all(10),
            indicatorColor: Colors.white,
            indicatorWeight: 1,
            indicatorSize: TabBarIndicatorSize.tab,
            dragStartBehavior: DragStartBehavior.down,
            tabs: [
              Icon(Icons.grid_on),
              Icon(Icons.video_library_outlined),
              Icon(Icons.person_add_alt),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                //Posts
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 1,
                    crossAxisSpacing: 1,
                    childAspectRatio: 1.1 / 2,
                  ),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index] ;
                    return Image.network(
                      post['thumbnail_url'],
                    );
                  },
                ),

                //reels
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 1,
                    crossAxisSpacing: 1,
                    childAspectRatio: 0.9 / 1.6,
                  ),
                  itemCount: reals.length,
                  itemBuilder: (context, index) {
                    final reel = reals[index];
                    return GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => VideoPage(
                        videoLink: reel['video_url'],
                        reelCaption: reel,
                        userImg: userImage,
                        userName: userName,
                      ),)),
                      child: Image.network(
                        // img[index],
                        reel['thumbnail_url'],
                      ),
                    );
                  },
                ),

                //mention
                Icon(Icons.person_add_alt),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
