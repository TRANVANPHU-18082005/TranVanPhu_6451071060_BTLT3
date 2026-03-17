import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String _position = "Tap anywhere";

  void _updatePosition(PointerDownEvent event) {
    setState(() {
      _position =
          "X: ${event.localPosition.dx.toStringAsFixed(1)}, "
          "Y: ${event.localPosition.dy.toStringAsFixed(1)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pointer Demo'), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Listener(
              onPointerDown: _updatePosition,
              child: Container(
                width: double.infinity,
                color: Colors.blue.shade100,
                child: const Center(
                  child: Text('Touch here', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(_position, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
