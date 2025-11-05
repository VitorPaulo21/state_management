import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MainCounter extends StatelessWidget {
  const MainCounter({
    super.key,
    required this.title,
    required this.counter,
    required this.incrementCounter,
    required this.decrementCounter,
  });

  final String title;
  final int counter;
  final void Function() incrementCounter;
  final void Function() decrementCounter;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text('$counter', style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "Increment",
            onPressed: incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
          Gap(15),
          FloatingActionButton(
            heroTag: "Decrement",
            onPressed: decrementCounter,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
