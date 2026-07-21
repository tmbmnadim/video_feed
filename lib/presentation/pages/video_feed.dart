import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/presentation/state/feed_video_notifier.dart';
import 'package:video/presentation/widgets/ex_feed_video_player.dart';
import 'package:video/presentation/widgets/feed_video_player.dart';
import 'package:video/presentation/widgets/snap_scroll_physics.dart';

class VideoFeed extends ConsumerWidget {
  const VideoFeed({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text("For you")),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemHeight = constraints.maxHeight;
            return NotificationListener<ScrollEndNotification>(
              onNotification: (n) => ref
                  .read(feedVideoProvider.notifier)
                  .onNotification(n, itemHeight),
              child: Consumer(
                builder: (context, ref, _) {
                  final feedState = ref.watch(feedVideoProvider);
                  return ListView.builder(
                    itemCount: feedState.videos.length,
                    itemExtent: itemHeight,
                    physics: SnapScrollPhysics(itemHeight: itemHeight),
                    itemBuilder: (context, index) {
                      final video = feedState.videos[index];
                      print("$index, ${feedState.currentIdx}");
                      return SizedBox(
                        width: double.infinity,
                        height: itemHeight,
                        child: FeedVideoPlayer(
                          videoUrl: video.videoUrl,
                          placeholderImage: video.thumbnail,
                          aspectRatio: 9 / 16,
                          isActive: index == feedState.currentIdx,
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
