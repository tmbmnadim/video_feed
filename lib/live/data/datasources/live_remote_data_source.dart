import 'dart:convert';

import 'package:video/core/network/api_client.dart';
import 'package:video/live/data/models/live_status_event_model.dart';
import 'package:video/live/data/models/live_stream_model.dart';

abstract class LiveRemoteDataSource {
  Future<LiveStreamModel> startLiveStream({
    required String title,
    required String caption,
    required List<String> hashtags,
    required int width,
    required int height,
  });

  Future<LiveStreamModel> confirmLiveSession(String videoId);

  Future<LiveStreamModel> endLiveSession(String videoId);

  Future<LiveStreamModel> getLiveSession(String videoId);

  Future<List<LiveStreamModel>> getLiveSessions({String? status});

  Stream<LiveStatusEventModel> watchLiveStatus();
}

class LiveRemoteDataSourceImpl implements LiveRemoteDataSource {
  final ApiClient _client;

  LiveRemoteDataSourceImpl({ApiClient? client}) : _client = client ?? ApiClient();

  @override
  Future<LiveStreamModel> startLiveStream({
    required String title,
    required String caption,
    required List<String> hashtags,
    required int width,
    required int height,
  }) async {
    final json = await _client.post(
      '/live/start',
      body: {
        'title': title,
        'caption': caption,
        'hashtags': hashtags,
        'width': width,
        'height': height,
      },
    );
    return LiveStreamModel.fromJson(json as Map<String, dynamic>);
  }

  @override
  Future<LiveStreamModel> confirmLiveSession(String videoId) async {
    final json = await _client.post('/live/$videoId/confirm');
    return LiveStreamModel.fromJson(json as Map<String, dynamic>);
  }

  @override
  Future<LiveStreamModel> endLiveSession(String videoId) async {
    final json = await _client.post('/live/$videoId/end');
    return LiveStreamModel.fromJson(json as Map<String, dynamic>);
  }

  @override
  Future<LiveStreamModel> getLiveSession(String videoId) async {
    final json = await _client.get('/live/$videoId');
    return LiveStreamModel.fromJson(json as Map<String, dynamic>);
  }

  @override
  Future<List<LiveStreamModel>> getLiveSessions({String? status}) async {
    final json = await _client.get(
      '/live',
      queryParameters: {if (status != null) 'status': status},
    );
    return (json as List)
        .map((e) => LiveStreamModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Stream<LiveStatusEventModel> watchLiveStatus() {
    final channel = _client.connectWebSocket('/ws/live-status');
    return channel.stream.map((event) {
      final json = jsonDecode(event as String) as Map<String, dynamic>;
      return LiveStatusEventModel.fromJson(json);
    });
  }
}
