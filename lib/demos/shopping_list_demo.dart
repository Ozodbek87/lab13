import 'package:flutter/material.dart';

class ShoppingItem {
  const ShoppingItem(this.name, this.note);
  final String name;
  final String note;
}

class ShoppingListDemo extends StatefulWidget {
  const ShoppingListDemo({super.key});

  @override
  State<ShoppingListDemo> createState() => _ShoppingListDemoState();
}

class _ShoppingListDemoState extends State<ShoppingListDemo> {
  final _listKey = GlobalKey<AnimatedListState>();
  final _text = TextEditingController();
  final _items = <ShoppingItem>[
    const ShoppingItem('Milk', '2 litres'),
    const ShoppingItem('Bread', 'whole wheat'),
    const ShoppingItem('Rice', '1 kg'),
  ];
  bool _clearing = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _add() {
    final name = _text.text.trim();
    if (name.isEmpty) return;
    setState(() => _items.insert(0, ShoppingItem(name, 'just added')));
    _listKey.currentState!
        .insertItem(0, duration: const Duration(milliseconds: 300));
    _text.clear();
  }

  void _remove(int index) {
    final removed = _items[index];
    setState(() => _items.removeAt(index));
    _listKey.currentState!.removeItem(
      index,
      (context, animation) => _row(removed, animation, removing: true),
      duration: const Duration(milliseconds: 300),
    );
  }

  Future<void> _clearAll() async {
    if (_clearing) return;
    _clearing = true;
    while (mounted && _items.isNotEmpty) {
      _remove(0);
      await Future<void>.delayed(const Duration(milliseconds: 80));
    }
    _clearing = false;
  }

  Widget _row(ShoppingItem item, Animation<double> animation,
      {bool removing = false}) {
    final tile = Card(
      child: ListTile(
        title: Text(item.name),
        subtitle: Text(removing ? 'removing…' : item.note),
        trailing: removing
            ? null
            : IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => _remove(_items.indexOf(item)),
              ),
      ),
    );
    if (removing) {
      // fades and shrinks, still shows its own name
      return SizeTransition(
        sizeFactor: animation,
        child: FadeTransition(opacity: animation, child: tile),
      );
    }
    // slides in from the right
    return SizeTransition(
      sizeFactor: animation,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
            .animate(animation),
        child: tile,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping list'),
        actions: [TextButton(onPressed: _clearAll, child: const Text('Clear all'))],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _text,
                    decoration: const InputDecoration(
                        hintText: 'Add an item…', border: OutlineInputBorder()),
                    onSubmitted: (_) => _add(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(onPressed: _add, child: const Text('Add')),
              ],
            ),
          ),
          Expanded(
            child: AnimatedList(
              key: _listKey,
              initialItemCount: _items.length,
              itemBuilder: (context, index, animation) =>
                  _row(_items[index], animation),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: OutlinedButton(
              onPressed: null,
              child: Text(_items.isEmpty
                  ? 'Your list is empty. Add something!'
                  : '${_items.length} items'),
            ),
          ),
        ],
      ),
    );
  }
}
