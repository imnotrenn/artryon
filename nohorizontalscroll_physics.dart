import 'package:flutter/material.dart';

class NoHorizontalScrollPhysics extends ScrollPhysics {
  const NoHorizontalScrollPhysics({super.parent});

  @override
  NoHorizontalScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return NoHorizontalScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  bool shouldAcceptUserOffset(ScrollMetrics position) {
    return position.axis == Axis.vertical;
  }
}
