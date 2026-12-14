import 'package:flutter/material.dart';

class ImplicitDemo extends StatefulWidget {
  const ImplicitDemo({super.key});

  @override
  State<ImplicitDemo> createState() => _ImplicitDemoState();
}

class _ImplicitDemoState extends State<ImplicitDemo> {
  bool _big = false;
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Implicit animations')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 300,
              height: 240,
              child: AnimatedPadding(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOutBack,
                padding: EdgeInsets.all(_big ? 0 : 16),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  alignment: _big ? Alignment.center : Alignment.centerLeft,
                  child: AnimatedContainer(
                    key: const Key('box'),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    width: _big ? 220 : 100,
                    height: _big ? 220 : 100,
                    decoration: BoxDecoration(
                      color: _big ? Colors.teal : Colors.orange,
                      borderRadius: BorderRadius.circular(_big ? 48 : 8),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            AnimatedOpacity(
              opacity: _big ? 1.0 : 0.2,
              duration: const Duration(milliseconds: 400),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 400),
                style: TextStyle(
                  fontSize: _big ? 28 : 16,
                  fontWeight: _big ? FontWeight.bold : FontWeight.normal,
                  color: Colors.black87,
                ),
                child: const Text('Hello, motion!'),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  ),
                  // The key tells AnimatedSwitcher that the child is a *new*
                  // widget. Without it the Text is just updated: no animation.
                  child: Text(
                    '$_count',
                    key: ValueKey(_count),
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
                IconButton(
                  key: const Key('inc'),
                  icon: const Icon(Icons.add),
                  onPressed: () => setState(() => _count++),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _big = !_big),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
