import 'package:flutter/material.dart';

class BodyTres extends StatelessWidget {
  const BodyTres({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Home Settings',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}