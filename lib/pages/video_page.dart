import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_instgram/widgets/custom_text.dart';
import 'package:ionicons/ionicons.dart';
import 'package:video_player/video_player.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({
    super.key,
    required this.videoLink,
    required this.userName,
    required this.userImg,
    required this.reelCaption,
  });
  final String videoLink, userName, userImg;
  final Map reelCaption;

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late VideoPlayerController _controller;
  Map infoReel = {};

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoLink))..initialize().then((_) {
            setState(() {
              _controller.setLooping(true);
              _controller.play();
            });
        });
    // print("=======================");
    // print(widget.reelCaption['caption']['text']);
    // print("=======================");
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final titleReel =  widget.reelCaption['caption']['text'];
    final commentCount =  widget.reelCaption['comment_count'];
    final likeCount =  widget.reelCaption['like_count'];
    final reshareCount =  widget.reelCaption['reshare_count'];
    final playCount =  widget.reelCaption['play_count'];

    return Scaffold(
      // appBar: AppBar(),
      body: _controller.value.isInitialized ?
      GestureDetector(
        onTap: () {
          setState(() {
            _controller.value.isPlaying
                ? _controller.pause()
                : _controller.play();
          });
        },
        child: Stack(
          children: [
            // SizedBox.expand(child: VideoPlayer(_controller)),
            SizedBox.expand(child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            )),
            Positioned(
              top: 60,
              left: 20,
              right: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: Icon(Icons.arrow_back_ios),
                    onTap: () => Navigator.pop(context),
                  ),
                  CustomText(text: "Your Reels",fontSize: 19,),
                  Icon(Icons.camera_alt_outlined),
                ],

              ),
            ),
            Positioned(
              bottom: 190,
              right: 10,
              child: Column(
                children: [
                  Icon(Icons.favorite_border,size: 32,),
                  SizedBox(height: 3,),
                  CustomText(text: likeCount.toString(),color: Colors.white,),
                  SizedBox(height: 30,),
                  Icon(Ionicons.chatbubble_ellipses_outline,size: 32,),
                  SizedBox(height: 3,),
                  CustomText(text: commentCount.toString(),color: Colors.white,)
                  ,SizedBox(height: 30,),
                  Icon(Icons.send,size: 32,),
                  SizedBox(height: 3,),
                  CustomText(text: reshareCount.toString(),color: Colors.white,)
                  ,SizedBox(height: 30,),
                  Icon(Icons.more_horiz,size: 32,),
                  SizedBox(height: 3,),
                ],
              ),
            ),
            Positioned(
              bottom: 45,
              right: 10,
              left: 10,
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(widget.userImg),
                      ),
                      SizedBox(width: 20,),
                      CustomText(text: widget.userName,),
                    ],
                  ),
                  SizedBox(height: 13,),
                  Row(
                    children: [
                      Icon(Icons.more_horiz,size: 18,),
                      SizedBox(width: 4,),
                      SizedBox(
                        width: 350,
                        child: CustomText(text: titleReel.toString(),),
                      ),
                    ],
                  ),
                  SizedBox(height: 3,),
                  Divider(
                    color: Colors.white,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      children: [
                        Icon(Icons.remove_red_eye_outlined),
                        SizedBox(width: 5,),
                        CustomText(text: "${playCount.toString()} . View insights",),
                        Spacer(),
                        Icon(Icons.show_chart),
                        SizedBox(width: 5,),
                        CustomText(text: "Boost reel"),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ) : Center(child: CupertinoActivityIndicator(),),
    );
  }
}
