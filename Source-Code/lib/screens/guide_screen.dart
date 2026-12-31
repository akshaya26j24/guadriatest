import 'package:flutter/material.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rights & Guide')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Plain-language rights, examples, and practical guidance coming next.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
