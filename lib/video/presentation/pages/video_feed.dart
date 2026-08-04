import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/video/presentation/pages/live_screen.dart';
import 'package:video/video/presentation/state/feed_video_notifier.dart';
import 'package:video/video/presentation/widgets/feed_video_player.dart';
import 'package:video/video/presentation/widgets/snap_scroll_physics.dart';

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
                  if (feedState.isLoading && feedState.videos.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (feedState.error != null && feedState.videos.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Failed to load videos: ${feedState.error}'),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () =>
                                ref.read(feedVideoProvider.notifier).fetchVideos(),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: feedState.videos.length,
                    itemExtent: itemHeight,
                    physics: SnapScrollPhysics(itemHeight: itemHeight),
                    itemBuilder: (context, index) {
                      final video = feedState.videos[index];
                      if (video.isLive) {
                        return DecoratedBox(
                          decoration: BoxDecoration(color: Colors.white),
                          child: Column(
                            children: [
                              Text(
                                'This is a live press the button below to join',
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          FeedLiveScreen(video: video),
                                    ),
                                  );
                                },
                                child: Text("Join Live"),
                              ),
                            ],
                          ),
                        );
                      }
                      return SizedBox(
                        width: double.infinity,
                        height: itemHeight,
                        child: FeedVideoPlayer(
                          videoDetails: video,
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
