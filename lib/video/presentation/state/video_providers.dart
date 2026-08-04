import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/video/data/datasources/video_remote_data_source.dart';
import 'package:video/video/data/repositories/video_repository_impl.dart';
import 'package:video/video/domain/repositories/video_repository.dart';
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
