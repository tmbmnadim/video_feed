class FeedVideoDetails {
  final String id;
  final String thumbnail;
  final String videoUrl;
  final String caption;
  final String hashtags;
  final int width;
  final int height;

  const FeedVideoDetails({
    required this.id,
    required this.thumbnail,
    required this.videoUrl,
    required this.caption,
    required this.hashtags,
    required this.width,
    required this.height,
  });

  @override
  bool operator ==(Object other) {
    return other is FeedVideoDetails && other.id == id && other.videoUrl == videoUrl;
  }

  @override
  int get hashCode => Object.hash(id, videoUrl);
}
