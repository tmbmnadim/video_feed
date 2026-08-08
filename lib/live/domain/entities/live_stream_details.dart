class LiveStreamDetails {
  final String videoId;
  final String streamKey;
  final String ingestUrl;
  final String playbackUrl;
  final String status;
  final String title;
  final String caption;
  final List<String> hashtags;
  final String? startedAt;
  final String? endedAt;

  const LiveStreamDetails({
    required this.videoId,
    required this.streamKey,
    required this.ingestUrl,
    required this.playbackUrl,
    required this.status,
    required this.title,
    required this.caption,
    required this.hashtags,
    this.startedAt,
    this.endedAt,
  });

  @override
  bool operator ==(Object other) {
    return other is LiveStreamDetails && other.videoId == videoId && other.streamKey == streamKey;
  }

  @override
  int get hashCode => Object.hash(videoId, streamKey);
}
