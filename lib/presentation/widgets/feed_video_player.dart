import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/presentation/state/video_player_notifier.dart';
import 'package:video_player/video_player.dart';

class FeedVideoPlayer extends ConsumerWidget {
  final String videoUrl;
  final String placeholderImage;
  final double aspectRatio;
  final bool isActive;
  const FeedVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.placeholderImage,
    required this.aspectRatio,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(videoPlayerProvider(videoUrl).notifier);
    notifier.initialize();
    return SizedBox(
      width: double.infinity,
      height:
          MediaQuery.sizeOf(context).height -
          kToolbarHeight -
          MediaQuery.paddingOf(context).top,
      child: Center(
        child: Consumer(
          builder: (context, ref, _) {
            final state = ref.watch(videoPlayerProvider(videoUrl));
            if (state.isLoading) {
              return CircularProgressIndicator.adaptive();
            }
            if (state.errorMessage != null || state.playerController == null) {
              return Text(
                state.errorMessage!,
                style: TextStyle(color: Colors.red, fontSize: 16),
              );
            }
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AspectRatio(
                  aspectRatio: state.playerController!.value.aspectRatio,
                  child: VideoPlayer(state.playerController!),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
