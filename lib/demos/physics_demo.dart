import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class PhysicsDemo extends StatefulWidget {
  const PhysicsDemo({super.key});

  @override
  State<PhysicsDemo> createState() => _PhysicsDemoState();
}

class _PhysicsDemoState extends State<PhysicsDemo>
    with TickerProviderStateMixin {
  // Spring card (drag and release)
  late final AnimationController _controller =
      AnimationController.unbounded(vsync: this);
  Alignment _dragAlignment = Alignment.center;
  Animation<Alignment?> _animation =
      const AlwaysStoppedAnimation<Alignment?>(Alignment.center);

  // Falling ball: bounded controller for gravity, unbounded one for the bounce
  late final AnimationController _gravity = AnimationController(vsync: this);
  late final AnimationController _bounce =
      AnimationController.unbounded(vsync: this);
  static const _bounceSpring =
      SpringDescription(mass: 1, stiffness: 200, damping: 8);

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _dragAlignment = _animation.value ?? Alignment.center);
    });
    _gravity.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _bounce.animateWith(SpringSimulation(_bounceSpring, 0, 0, -4));
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _gravity.dispose();
    _bounce.dispose();
    super.dispose();
  }

  void _runSpring(Offset pixelsPerSecond, Size size) {
    _animation = _controller
        .drive(AlignmentTween(begin: _dragAlignment, end: Alignment.center));
    final velocity = Offset(
      pixelsPerSecond.dx / size.width,
      pixelsPerSecond.dy / size.height,
    ).distance;
    const spring = SpringDescription(mass: 1, stiffness: 180, damping: 12);
    _controller.animateWith(SpringSimulation(spring, 0, 1, -velocity));
  }

  void _drop() {
    _bounce
      ..stop()
      ..value = 0;
    _gravity
      ..stop()
      ..value = 0;
    _gravity.animateWith(GravitySimulation(2.0, 0, 1, 0));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Physics: spring and gravity')),
      body: Stack(
        children: [
          // ball
          IgnorePointer(
            child: AnimatedBuilder(
              animation: Listenable.merge([_gravity, _bounce]),
              builder: (context, _) {
                final up = _bounce.value < 0 ? _bounce.value : 0.0;
                return Align(
                  alignment: Alignment(0.85, -1 + 2 * _gravity.value + 2 * up),
                  child: const Icon(Icons.circle, size: 36, color: Colors.orange),
                );
              },
            ),
          ),
          // draggable card
          GestureDetector(
            onPanDown: (_) => _controller.stop(),
            onPanUpdate: (details) => setState(() {
              _dragAlignment += Alignment(
                details.delta.dx / (size.width / 2),
                details.delta.dy / (size.height / 2),
              );
            }),
            onPanEnd: (details) =>
                _runSpring(details.velocity.pixelsPerSecond, size),
            child: Align(
              alignment: _dragAlignment,
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: FlutterLogo(size: 96),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _drop,
        icon: const Icon(Icons.arrow_downward),
        label: const Text('Drop'),
      ),
    );
  }
}
