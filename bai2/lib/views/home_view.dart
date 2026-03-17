import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Color _boxColor = Colors.blue;

  void _toggleColor() {
    setState(() {
      _boxColor = _boxColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Double Tap Demo'), centerTitle: true),
      body: Center(
        child: GestureDetector(
          onDoubleTap: _toggleColor,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: _boxColor,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
    );
  }
}
