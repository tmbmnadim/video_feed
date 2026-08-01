import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ThumbnailWidget extends StatelessWidget {
  const ThumbnailWidget({
    super.key,
    required this.aspectRatio,
    required this.placeholderImage,
  });

  final double aspectRatio;
  final String placeholderImage;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black87,
          image: DecorationImage(
            image: CachedNetworkImageProvider(placeholderImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
            padding: EdgeInsets.all(30),
            child: CircularProgressIndicator.adaptive(),
          ),
        ),
      ),
    );
  }
}
