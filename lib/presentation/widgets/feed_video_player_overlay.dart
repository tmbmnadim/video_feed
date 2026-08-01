import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class FeedVideoPlayerOverlay extends StatefulWidget {
  const FeedVideoPlayerOverlay({
    super.key,
    required this.onPlayIconTap,
    required this.isPlaying,
    required this.caption,
    required this.controller,
  });

  final VoidCallback onPlayIconTap;
  final bool isPlaying;
  final String caption;
  final VideoPlayerController? controller;

  @override
  State<FeedVideoPlayerOverlay> createState() => _FeedVideoPlayerOverlayState();
}

class _FeedVideoPlayerOverlayState extends State<FeedVideoPlayerOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _animation;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animation = Tween(begin: 1.0, end: 0.0).animate(_animationController);
    _syncWithPlaybackState();
  }

  @override
  void didUpdateWidget(covariant FeedVideoPlayerOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPlaying != widget.isPlaying) {
      _syncWithPlaybackState();
    }
  }

  // Reacts to `isPlaying` regardless of why it changed: user tap,
  // scrolling away, app backgrounding, buffering, video completion, etc.
  void _syncWithPlaybackState() {
    _hideTimer?.cancel();
    if (widget.isPlaying) {
      _hideTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) _animationController.forward();
      });
    } else {
      _animationController.reset();
    }
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPlayIconTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 100),
            AnimatedBuilder(
              animation: _animation,
              builder: (BuildContext context, Widget? child) {
                return Opacity(opacity: _animation.value, child: child);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(8),
                child: Icon(
                  widget.isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 60,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 100,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.caption,
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  if (widget.controller != null)
                    VideoProgressIndicator(
                      widget.controller!,
                      allowScrubbing: true,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
