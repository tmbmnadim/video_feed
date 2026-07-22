import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/domain/entities/feed_video_details.dart';
import 'package:video/presentation/state/video_player_notifier.dart';
import 'package:video/presentation/widgets/feed_video_player_overlay.dart';
import 'package:video/presentation/widgets/thumbnail_widget.dart';
import 'package:video_player/video_player.dart';

class FeedVideoPlayer extends ConsumerWidget {
  final FeedVideoDetails videoDetails;
  final bool isActive;
  const FeedVideoPlayer({
    super.key,
    required this.videoDetails,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = videoPlayerProvider(videoDetails.videoUrl);
    final notifier = ref.read(provider.notifier);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (isActive) {
        notifier.play();
      } else {
        notifier.pause();
      }
    });

    final aspectRatio = videoDetails.width / videoDetails.height;
    return SizedBox(
      width: double.infinity,
      height:
          MediaQuery.sizeOf(context).height -
          kToolbarHeight -
          MediaQuery.paddingOf(context).top,
      child: Center(
        child: Consumer(
          builder: (context, ref, _) {
            final state = ref.watch(provider);
            return Stack(
              alignment: Alignment.center,
              children: [
                if (state.isLoading)
                  ThumbnailWidget(
                    aspectRatio: aspectRatio,
                    placeholderImage: videoDetails.thumbnail,
                  )
                else if (state.errorMessage != null ||
                    state.playerController == null)
                  Text(
                    state.errorMessage!,
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  )
                else
                  AspectRatio(
                    aspectRatio: state.playerController!.value.aspectRatio,
                    child: VideoPlayer(state.playerController!),
                  ),
                FeedVideoPlayerOverlay(
                  onPlayIconTap: notifier.togglePlay,
                  isPlaying: state.isPlaying,
                  caption: videoDetails.caption,
                  controller: state.playerController,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
