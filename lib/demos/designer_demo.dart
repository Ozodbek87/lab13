import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:rive/rive.dart'
    show RiveAnimation, StateMachineController, SMIInput, Artboard;

// ---- CHANGE THESE to match the files you downloaded --------------------
const kSuccessLottie = 'assets/lottie/success.json';
const kHeartLottie = 'assets/lottie/heart.json';
const kRiveFile = 'assets/rive/demo.riv';
const kRiveStateMachine = 'State Machine 1'; // name inside the .riv file
const kRiveBoolInput = 'Hover'; // a bool input of that state machine
// ------------------------------------------------------------------------

class DesignerDemo extends StatefulWidget {
  const DesignerDemo({super.key});

  @override
  State<DesignerDemo> createState() => _DesignerDemoState();
}

class _DesignerDemoState extends State<DesignerDemo>
    with TickerProviderStateMixin {
  late final AnimationController _lottie = AnimationController(vsync: this);
  late final AnimationController _like = AnimationController(vsync: this);
  bool _liked = false;
  SMIInput<bool>? _riveInput;

  @override
  void dispose() {
    _lottie.dispose();
    _like.dispose();
    super.dispose();
  }

  void _toggleLike() {
    if (_liked) {
      _like.reverse();
    } else {
      _like.forward();
    }
    setState(() => _liked = !_liked);
  }

  void _onRiveInit(Artboard artboard) {
    final c = StateMachineController.fromArtboard(artboard, kRiveStateMachine);
    if (c == null) return;
    artboard.addController(c);
    _riveInput = c.findInput<bool>(kRiveBoolInput);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lottie and Rive')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Lottie: exported from After Effects as JSON'),
          Lottie.asset(
            kSuccessLottie,
            controller: _lottie,
            height: 160,
            onLoaded: (composition) {
              _lottie
                ..duration = composition.duration
                ..forward();
            },
          ),
          FilledButton(
              onPressed: () => _lottie.forward(from: 0),
              child: const Text('Play again')),
          const SizedBox(height: 24),
          const Text('Lottie like button: tap = forward, tap again = reverse'),
          GestureDetector(
            onTap: _toggleLike,
            child: Lottie.asset(
              kHeartLottie,
              controller: _like,
              height: 100,
              onLoaded: (composition) => _like.duration = composition.duration,
            ),
          ),
          const SizedBox(height: 24),
          const Text('Rive: a .riv file with its own state machine'),
          SizedBox(
            height: 240,
            child: RiveAnimation.asset(
              kRiveFile,
              fit: BoxFit.contain,
              onInit: _onRiveInit,
            ),
          ),
          FilledButton(
            onPressed: () {
              final input = _riveInput;
              if (input != null) input.value = !input.value;
            },
            child: const Text('Toggle Rive input'),
          ),
        ],
      ),
    );
  }
}
