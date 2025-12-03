import 'package:api_movie/providers/screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:api_movie/widgets/widgets.dart';
import 'package:provider/provider.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text('Home Api Movie')),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HomeSwiper(size: size),
            SizedBox(height: 20,),
            ListViewMovie(size: size),
            SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}