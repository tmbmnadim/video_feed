import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/video/presentation/pages/video_feed.dart';
import 'package:video/video/presentation/state/feed_video_notifier.dart';
import 'package:video/video/presentation/state/feed_video_state.dart';

final feedVideoProvider =
    NotifierProvider.autoDispose<FeedVideoController, FeedVideoState>(
      FeedVideoController.new,
    );

class DemoScreen extends ConsumerWidget {
  const DemoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text("Demo Player")),
      body: Column(
        children: [
          SizedBox(width: double.infinity),
          Text(
            "Watch Videos",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10,),
          ElevatedButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => VideoFeed()));
            },
            child: Text("Watch Video"),
          ),
        ],
      ),
    );
  }
}
