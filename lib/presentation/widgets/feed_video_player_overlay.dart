import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class FeedVideoPlayerOverlay extends StatelessWidget {
  const FeedVideoPlayerOverlay({
    super.key,
    required this.onPlayIconTap,
    required this.isPlaying,
    required this.caption,
    required this.controller,
  });

  final VoidCallback onPlayIconTap;
  final bool isPlaying;
  final String caption;
  final VideoPlayerController? controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(height: 100),
          IconButton.filled(
            onPressed: onPlayIconTap,
            icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow, size: 60),
            style: IconButton.styleFrom(backgroundColor: Colors.redAccent.shade700),
          ),
          SizedBox(
            height: 100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  caption,
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                if (controller != null)
                  VideoProgressIndicator(controller!, allowScrubbing: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
