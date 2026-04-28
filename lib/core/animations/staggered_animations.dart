import 'package:flutter/material.dart';

/// Wraps a child widget with staggered fade + slide animation
class StaggeredAnimationItem extends StatelessWidget {
  final int index;
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset beginOffset;

  const StaggeredAnimationItem({
    super.key,
    required this.index,
    required this.child,
    this.delay = const Duration(milliseconds: 80),
    this.duration = const Duration(milliseconds: 400),
    this.beginOffset = const Offset(0, 0.15),
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration + (delay * index),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(
              beginOffset.dx * (1 - value) * 50,
              beginOffset.dy * (1 - value) * 50,
            ),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

/// Animates a list of children with stagger
class StaggeredColumn extends StatelessWidget {
  final List<Widget> children;
  final Duration staggerDelay;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisAlignment mainAxisAlignment;
  final MainAxisSize mainAxisSize;

  const StaggeredColumn({
    super.key,
    required this.children,
    this.staggerDelay = const Duration(milliseconds: 80),
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: List.generate(children.length, (index) {
        return StaggeredAnimationItem(
          index: index,
          delay: staggerDelay,
          child: children[index],
        );
      }),
    );
  }
}
