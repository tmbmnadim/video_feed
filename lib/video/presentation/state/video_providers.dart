import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/video/data/datasources/health_remote_data_source.dart';
import 'package:video/video/data/datasources/video_remote_data_source.dart';
import 'package:video/video/data/repositories/health_repository_impl.dart';
import 'package:video/video/data/repositories/video_repository_impl.dart';
import 'package:video/video/domain/repositories/health_repository.dart';
import 'package:video/video/domain/repositories/video_repository.dart';
import 'package:video/video/domain/usecases/check_health.dart';
import 'package:video/video/domain/usecases/get_video.dart';
import 'package:video/video/domain/usecases/get_videos.dart';

final videoRemoteDataSourceProvider = Provider<VideoRemoteDataSource>((ref) {
  return VideoRemoteDataSourceImpl();
});

final videoRepositoryProvider = Provider<VideoRepository>((ref) {
  return VideoRepositoryImpl(ref.watch(videoRemoteDataSourceProvider));
});

final getVideosProvider = Provider<GetVideos>((ref) {
  return GetVideos(ref.watch(videoRepositoryProvider));
});

final getVideoProvider = Provider<GetVideo>((ref) {
  return GetVideo(ref.watch(videoRepositoryProvider));
});

final healthRemoteDataSourceProvider = Provider<HealthRemoteDataSource>((ref) {
  return HealthRemoteDataSourceImpl();
});

final healthRepositoryProvider = Provider<HealthRepository>((ref) {
  return HealthRepositoryImpl(ref.watch(healthRemoteDataSourceProvider));
});

final checkHealthProvider = Provider<CheckHealth>((ref) {
  return CheckHealth(ref.watch(healthRepositoryProvider));
});
