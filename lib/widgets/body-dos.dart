import 'package:flutter/material.dart';

class BodyDos extends StatelessWidget {
  const BodyDos({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '-Home Profile-',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}