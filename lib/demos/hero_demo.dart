import 'package:flutter/material.dart';

class HeroDemo extends StatelessWidget {
  const HeroDemo({super.key});

  static const colors = [Colors.red, Colors.green, Colors.blue, Colors.amber];
  static const radius = BorderRadius.all(Radius.circular(20));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared element (Hero)')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          for (final (i, color) in colors.indexed)
            GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => HeroDetail(tag: 'box-$i', index: i, color: color),
              )),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'box-$i',
                    child: ClipRRect(
                      borderRadius: radius,
                      child: Container(color: color),
                    ),
                  ),
                  Center(
                    child: Hero(
                      tag: 'title-$i',
                      child: Material(
                        color: Colors.transparent,
                        child: Text('Box $i',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 20)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class HeroDetail extends StatelessWidget {
  const HeroDetail(
      {super.key, required this.tag, required this.index, required this.color});
  final String tag;
  final int index;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tag)),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: tag,
                  child: ClipRRect(
                    borderRadius: HeroDemo.radius,
                    child: Container(color: color),
                  ),
                ),
                Center(
                  child: Hero(
                    tag: 'title-$index',
                    child: Material(
                      color: Colors.transparent,
                      child: Text('Box $index',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 20)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
                'Same tag on two routes: Flutter flies the widget between them.'),
          ),
        ],
      ),
    );
  }
}
