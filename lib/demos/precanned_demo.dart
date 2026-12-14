import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

class PrecannedDemo extends StatefulWidget {
  const PrecannedDemo({super.key});

  @override
  State<PrecannedDemo> createState() => _PrecannedDemoState();
}

class _PrecannedDemoState extends State<PrecannedDemo> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pre-canned (Material motion)')),
      body: PageTransitionSwitcher(
        transitionBuilder: (child, primary, secondary) => FadeThroughTransition(
          animation: primary,
          secondaryAnimation: secondary,
          child: child,
        ),
        child: _tab == 0
            ? const Inbox(key: ValueKey('inbox'))
            : const Starred(key: ValueKey('starred')),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.inbox), label: 'Inbox'),
          NavigationDestination(icon: Icon(Icons.star), label: 'Starred'),
        ],
      ),
    );
  }
}

class Inbox extends StatelessWidget {
  const Inbox({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        children: [
          for (var i = 1; i <= 5; i++)
            OpenContainer(
              closedBuilder: (context, open) =>
                  ListTile(title: Text('Message $i'), onTap: open),
              openBuilder: (context, close) => Scaffold(
                appBar: AppBar(title: Text('Message $i')),
                body: const Center(child: Text('The tile grew into this page.')),
              ),
            ),
        ],
      );
}

class Starred extends StatelessWidget {
  const Starred({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('No starred messages'));
}

/// T13: SharedAxisTransition onboarding + FadeScale dialog.
class OnboardingDemo extends StatefulWidget {
  const OnboardingDemo({super.key});

  @override
  State<OnboardingDemo> createState() => _OnboardingDemoState();
}

class _OnboardingDemoState extends State<OnboardingDemo> {
  static const _steps = ['Welcome to Motion Lab', 'Pick a demo', 'Watch it move'];
  int _step = 0;
  bool _reverse = false;

  void _go(int delta) => setState(() {
        _reverse = delta < 0;
        _step += delta;
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared axis + dialog')),
      body: Column(
        children: [
          Expanded(
            child: PageTransitionSwitcher(
              reverse: _reverse,
              transitionBuilder: (child, primary, secondary) =>
                  SharedAxisTransition(
                animation: primary,
                secondaryAnimation: secondary,
                transitionType: SharedAxisTransitionType.horizontal,
                child: child,
              ),
              child: Center(
                key: ValueKey(_step),
                child: Text('${_step + 1}/3  ${_steps[_step]}',
                    style: Theme.of(context).textTheme.headlineSmall),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                    onPressed: _step > 0 ? () => _go(-1) : null,
                    child: const Text('Back')),
                OutlinedButton(
                  onPressed: () => showModal<void>(
                    context: context,
                    configuration: const FadeScaleTransitionConfiguration(),
                    builder: (context) => AlertDialog(
                      title: const Text('Fade + scale'),
                      content: const Text('Material motion for dialogs.'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close')),
                      ],
                    ),
                  ),
                  child: const Text('Open dialog'),
                ),
                FilledButton(
                    onPressed: _step < _steps.length - 1 ? () => _go(1) : null,
                    child: const Text('Next')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
