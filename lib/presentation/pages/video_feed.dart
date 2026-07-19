import 'package:flutter/material.dart';

class VideoFeed extends StatelessWidget {
  const VideoFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("For you")),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemHeight = constraints.maxHeight;
            return ListView.builder(
              itemCount: 10,
              physics: SnapScrollPhysics(itemHeight: itemHeight),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: double.infinity,
                  height: itemHeight,
                  child: Container(
                    color: Colors.green,
                    child: Center(child: Text("CARD: $index")),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class SnapScrollPhysics extends ScrollPhysics {
  final double itemHeight;

  const SnapScrollPhysics({required this.itemHeight, super.parent});

  @override
  SnapScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return SnapScrollPhysics(
      itemHeight: itemHeight,
      parent: buildParent(ancestor),
    );
  }

  double _getTargetPixels(
    ScrollMetrics position,
    Tolerance tolerance,
    double velocity,
  ) {
    double itemIndex = position.pixels / itemHeight;
    if (velocity < -tolerance.velocity) {
      itemIndex = itemIndex.floorToDouble();
    } else if (velocity > tolerance.velocity) {
      itemIndex = itemIndex.ceilToDouble();
    } else {
      itemIndex = itemIndex.roundToDouble();
    }
    return itemIndex * itemHeight;
  }

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    final tolerance = this.tolerance;
    final target = _getTargetPixels(position, tolerance, velocity);
    if (target != position.pixels) {
      return ScrollSpringSimulation(
        spring,
        position.pixels,
        target,
        velocity,
        tolerance: tolerance,
      );
    }
    return null;
  }

  @override
  bool get allowImplicitScrolling => false;
}
