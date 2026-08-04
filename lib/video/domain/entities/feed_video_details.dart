class FeedVideoDetails {
  final String id;
  final String thumbnail;
  final String videoUrl;
  final String caption;
  final List<String> hashtags;
  final bool isLive;
  final int width;
  final int height;

  const FeedVideoDetails({
    required this.id,
    required this.thumbnail,
    required this.videoUrl,
    required this.caption,
    required this.hashtags,
    required this.width,
    required this.isLive,
    required this.height,
  });

  @override
  bool operator ==(Object other) {
    return other is FeedVideoDetails && other.id == id && other.videoUrl == videoUrl;
  }

  @override
  int get hashCode => Object.hash(id, videoUrl);
}
