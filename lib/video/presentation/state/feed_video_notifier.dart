import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/video/domain/entities/feed_video_details.dart';
import 'package:video/video/presentation/state/feed_video_state.dart';

final feedVideoProvider =
    NotifierProvider.autoDispose<FeedVideoController, FeedVideoState>(
      FeedVideoController.new,
    );

const _sampleVideos = [
  FeedVideoDetails(
    id: '1',
    caption: 'Bee\n#bee #macro',
    hashtags: '#bee #macro',
    videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    thumbnail: 'https://picsum.photos/id/1015/400/711',
    isLive: false,
    width: 1280,
    height: 720,
  ),
  FeedVideoDetails(
    id: '3',
    caption: 'Butterfly',
    hashtags: '#butterfly #macro',
    videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    thumbnail: 'https://picsum.photos/id/1016/400/711',
    isLive: false,
    width: 1280,
    height: 720,
  ),
  FeedVideoDetails(
    id: '4',
    caption: 'This is a test live',
    hashtags: '#live #test',
    videoUrl: 'https://cph-p2p-msl.akamaized.net/hls/live/2000341/test/master.m3u8',
    thumbnail: 'https://picsum.photos/id/1018/400/711',
    isLive: true,
    width: 1280,
    height: 720,
  ),
  FeedVideoDetails(
    id: '5',
    caption: 'Big Buck Bunny',
    hashtags: '#bigbuckbunny #animation',
    videoUrl: 'https://test-videos.co.uk/vids/bigbuckbunny/mp4/h264/360/Big_Buck_Bunny_360_10s_1MB.mp4',
    thumbnail: 'https://picsum.photos/id/1018/400/711',
    isLive: false,
    width: 1280,
    height: 720,
  ),
  FeedVideoDetails(
    id: '6',
    caption: 'Sintel',
    hashtags: '#sintel #shortfilm',
    videoUrl: 'https://test-videos.co.uk/vids/sintel/mp4/h264/360/Sintel_360_10s_1MB.mp4',
    thumbnail: 'https://picsum.photos/id/1019/400/711',
    isLive: false,
    width: 1280,
    height: 720,
  ),
  FeedVideoDetails(
    id: '7',
    caption: 'Jellyfish',
    hashtags: '#jellyfish #ocean',
    videoUrl: 'https://test-videos.co.uk/vids/jellyfish/mp4/h264/360/Jellyfish_360_10s_1MB.mp4',
    thumbnail: 'https://picsum.photos/id/1024/400/711',
    isLive: false,
    width: 1280,
    height: 720,
  ),
  FeedVideoDetails(
    id: '8',
    caption: 'Big Buck Bunny (full)',
    hashtags: '#bigbuckbunny #blender',
    videoUrl: 'https://download.blender.org/peach/bigbuckbunny_movies/BigBuckBunny_320x180.mp4',
    thumbnail: 'https://picsum.photos/id/1025/400/711',
    isLive: false,
    width: 1280,
    height: 720,
  ),
];

class FeedVideoController extends Notifier<FeedVideoState> {
  @override
  build() {
    return FeedVideoState.initial().copyWith(videos: _sampleVideos);
  }

  bool onNotification(ScrollNotification notification, double itemHeight) {
    state = state.copyWith(currentIdx: (notification.metrics.pixels / itemHeight).round());
    return true;
  }
}
