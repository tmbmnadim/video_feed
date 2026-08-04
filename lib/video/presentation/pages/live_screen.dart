import 'package:flutter/material.dart';
import 'package:video/video/domain/entities/feed_video_details.dart';
import 'package:video/video/presentation/widgets/feed_video_player.dart';

class FeedLiveScreen extends StatefulWidget {
  final FeedVideoDetails video;
  const FeedLiveScreen({super.key, required this.video});

  @override
  State<FeedLiveScreen> createState() => _FeedLiveScreenState();
}

class _FeedLiveScreenState extends State<FeedLiveScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Live")),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemHeight = constraints.maxHeight;
            return SizedBox(
              width: double.infinity,
              height: itemHeight,
              child: FeedVideoPlayer(
                videoDetails: widget.video,
                isActive: true,
              ),
            );
          },
        ),
      ),
    );
  }
}
