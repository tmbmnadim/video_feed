import 'package:flutter/material.dart';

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
    if (position.pixels < 0) {
      itemIndex = itemIndex.ceilToDouble();
    }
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
    final tolerance = toleranceFor(position);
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
