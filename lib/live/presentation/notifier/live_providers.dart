import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/live/data/datasources/live_remote_data_source.dart';
import 'package:video/live/data/repositories/live_repository_impl.dart';
import 'package:video/live/domain/repositories/live_repository.dart';
import 'package:video/live/domain/usecases/confirm_live_session.dart';
import 'package:video/live/domain/usecases/end_live_session.dart';
import 'package:video/live/domain/usecases/fetch_stream_key.dart';
import 'package:video/live/domain/usecases/get_live_session.dart';
import 'package:video/live/domain/usecases/get_live_sessions.dart';
import 'package:video/live/domain/usecases/watch_live_status.dart';

final liveRemoteDataSourceProvider = Provider<LiveRemoteDataSource>((ref) {
  return LiveRemoteDataSourceImpl();
});

final liveRepositoryProvider = Provider<LiveRepository>((ref) {
  return LiveRepositoryImpl(ref.watch(liveRemoteDataSourceProvider));
});

final fetchStreamKeyProvider = Provider<FetchStreamKey>((ref) {
  return FetchStreamKey(ref.watch(liveRepositoryProvider));
});

final confirmLiveSessionProvider = Provider<ConfirmLiveSession>((ref) {
  return ConfirmLiveSession(ref.watch(liveRepositoryProvider));
});

final endLiveSessionProvider = Provider<EndLiveSession>((ref) {
  return EndLiveSession(ref.watch(liveRepositoryProvider));
});

final getLiveSessionProvider = Provider<GetLiveSession>((ref) {
  return GetLiveSession(ref.watch(liveRepositoryProvider));
});

final getLiveSessionsProvider = Provider<GetLiveSessions>((ref) {
  return GetLiveSessions(ref.watch(liveRepositoryProvider));
});

final watchLiveStatusProvider = Provider<WatchLiveStatus>((ref) {
  return WatchLiveStatus(ref.watch(liveRepositoryProvider));
});
