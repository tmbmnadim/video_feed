import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/presentation/pages/video_feed.dart';
import 'package:video/presentation/state/feed_video_controller.dart';

final feedVideoProvider =
    NotifierProvider.autoDispose<FeedVideoController, int>(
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
