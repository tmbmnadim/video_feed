import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:video_player/video_player.dart';

class FeedVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final String placeholderImage;
  final double aspectRatio;
  const FeedVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.placeholderImage,
    required this.aspectRatio,
  });

  @override
  State<FeedVideoPlayer> createState() => _FeedVideoPlayerState();
}

class _FeedVideoPlayerState extends State<FeedVideoPlayer> {
  VideoPlayerController? _controller;
  Future<void>? _initializeVideoPlayerFuture;
  Future<void>? _playVideoFuture;
  @override
  void initState() {
    super.initState();
    initializeVideoPlayer();
  }

  void initializeVideoPlayer() {
    try {
      final uri = Uri.tryParse(widget.videoUrl);
      if (uri == null) {
        throw Exception('Invalid video URL');
      }
      _controller = VideoPlayerController.networkUrl(uri);
      _initializeVideoPlayerFuture = _controller!.initialize();
      _playVideoFuture = _initializeVideoPlayerFuture!.then((_) async {
        SchedulerBinding.instance.addPostFrameCallback((_) async {
          if (!mounted) return;
          setState(() {});
          await _controller!.play();
          if (!mounted) return;
          setState(() {});
        });
      });
    } catch (e, s) {
      log(
        'Error initializing video player for video ${widget.videoUrl}: $e',
        stackTrace: s,
      );
    }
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
