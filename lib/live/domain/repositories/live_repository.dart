import 'package:video/live/domain/entities/live_status_event.dart';
import 'package:video/live/domain/entities/live_stream_details.dart';

abstract class LiveRepository {
  Future<LiveStreamDetails> startLiveStream({
    required String title,
    required String caption,
    required List<String> hashtags,
    required int width,
    required int height,
  });

  Future<LiveStreamDetails> confirmLiveSession(String videoId);

  Future<LiveStreamDetails> endLiveSession(String videoId);

  Future<LiveStreamDetails> getLiveSession(String videoId);

  Future<List<LiveStreamDetails>> getLiveSessions({String? status});

  Stream<LiveStatusEvent> watchLiveStatus();
}
