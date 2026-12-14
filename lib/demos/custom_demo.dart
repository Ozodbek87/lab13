import 'package:flutter/material.dart';

import '../widgets/ring_painter.dart';
import '../widgets/wave_painter.dart';

class CustomDemo extends StatefulWidget {
  const CustomDemo({super.key});

  @override
  State<CustomDemo> createState() => _CustomDemoState();
}

class _CustomDemoState extends State<CustomDemo>
    with SingleTickerProviderStateMixin {
  // one repeating controller drives both the wave and the dots
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))
        ..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Custom animation')),
        body: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: WavePainter(_controller, Colors.teal.shade200),
              child: const SizedBox.expand(),
            ),
            Align(
              alignment: const Alignment(0, -0.5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: 0.75),
                    duration: const Duration(milliseconds: 1500),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => CustomPaint(
                      size: const Size(140, 140),
                      painter: RingPainter(value),
                      child: SizedBox(
                        width: 140,
                        height: 140,
                        child: Center(
                          child: Text('${(value * 100).round()}%',
                              style: const TextStyle(fontSize: 28)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  CustomPaint(
                    size: const Size(120, 40),
                    painter: DotsPainter(_controller, Colors.teal),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
