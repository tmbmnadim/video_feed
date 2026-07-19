import 'package:flutter/material.dart';
import 'package:video/presentation/widgets/feed_video_player.dart';
import 'package:video/presentation/widgets/snap_scroll_physics.dart';

class VideoFeed extends StatelessWidget {
  const VideoFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("For you")),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemHeight = constraints.maxHeight;
            return ListView.builder(
              itemCount: 10,
              physics: SnapScrollPhysics(itemHeight: itemHeight),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: double.infinity,
                  height: itemHeight,
                  child: FeedVideoPlayer(
                    videoUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
                    placeholderImage:
                        'https://peach.blender.org/wp-content/uploads/bbb-splash.png',
                    aspectRatio: 9 / 16,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
