import 'package:flutter/material.dart';

class messageScreen extends StatelessWidget {
  const messageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Messages"),
        backgroundColor: const Color.fromARGB(255, 201, 74, 148),
      ),
    );
  }
}