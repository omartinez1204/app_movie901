import 'package:flutter/material.dart';

class BodyUno extends StatelessWidget {
  const BodyUno({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Home movies',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}