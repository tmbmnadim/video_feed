import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:video_player/video_player.dart';

class ExFeedVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final String placeholderImage;
  final double aspectRatio;
  final bool isActive;
  const ExFeedVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.placeholderImage,
    required this.aspectRatio,
    required this.isActive,
  });

  @override
  State<ExFeedVideoPlayer> createState() => _ExFeedVideoPlayerState();
}

class _ExFeedVideoPlayerState extends State<ExFeedVideoPlayer> {
  
  VideoPlayerController? _controller;
  Future<void>? _initializeVideoPlayerFuture;
  Future<void>? _playVideoFuture;
  @override
  void initState() {
    super.initState();
    initializeVideoPlayer();
  }

  @override
  void didChangeDependencies() {
    playPauseVideo();
    super.didChangeDependencies();
  }

  void initializeVideoPlayer() async {
    try {
      final uri = Uri.tryParse(widget.videoUrl);
      if (uri == null) {
        throw Exception('Invalid video URL');
      }

      _controller = VideoPlayerController.networkUrl(uri)..setLooping(true);

      _initializeVideoPlayerFuture = _controller!.initialize();
      await _initializeVideoPlayerFuture!;
      

      SchedulerBinding.instance.addPostFrameCallback((_) => setState(() {}));
      _playVideoFuture = playPauseVideo();
    } catch (e, s) {
      log(
        'Error initializing video player for video ${widget.videoUrl}: $e',
        stackTrace: s,
      );
    }
  }

  Future<void> playPauseVideo() async {
    if (widget.isActive &&
        _controller!.value.isInitialized &&
        !_controller!.value.isPlaying) {
      print("Play the video");
      await _controller!.play();
    } else if (!_controller!.value.isInitialized) {
      print("Uninitialized!");
      return;
    } else {
      print("Pause the video");
      await _controller!.pause();
    }
    SchedulerBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _controller?.dispose();
    _initializeVideoPlayerFuture = null;
    _playVideoFuture = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height:
          MediaQuery.sizeOf(context).height -
          kToolbarHeight -
          MediaQuery.paddingOf(context).top,
      child: Builder(
        builder: (context) {
          if (_initializeVideoPlayerFuture == null) {
            return CachedNetworkImage(
              imageUrl: widget.placeholderImage,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            );
          }
          return FutureBuilder<void>(
            future: _initializeVideoPlayerFuture,
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (asyncSnapshot.hasError) {
                return Center(
                  child: Text(
                    'Error initializing video player for video ${widget.videoUrl}: ${asyncSnapshot.error}',
                  ),
                );
              }
              return FutureBuilder<void>(
                future: _playVideoFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Error loading video for video ${widget.videoUrl}: ${snapshot.error}',
                      ),
                    );
                  } else {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AspectRatio(
                          aspectRatio: _controller!.value.aspectRatio,
                          child: VideoPlayer(_controller!),
                        ),
                      ],
                    );
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
