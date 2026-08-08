import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/live/presentation/pages/live_streaming_screen.dart';
import 'package:video/video/presentation/pages/video_feed.dart';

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
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => VideoFeed()));
            },
            child: Text("Watch Video"),
          ),
          SizedBox(height: 20),

          Text(
            "Create Video Videos",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => LiveStreamingScreen()));
            },
            child: Text("Go Live"),
          ),
        ],
      ),
    );
  }
}
