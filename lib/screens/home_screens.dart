import 'package:api_movie/providers/screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:api_movie/widgets/widgets.dart';
import 'package:provider/provider.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;

//TODO: --- Obtener el provider
    final providerBody = Provider.of<ScreenProvider>(context);

    final bodys = [
      BodyUno(),
      BodyDos(),
      BodyTres(),
    ];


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
            // ListViewMovie(size: size),
            // SizedBox(height: 20,),
            // ListViewMovie(size: size),
            // SizedBox(height: 20,),
            // ListViewMovie(size: size),
            // SizedBox(height: 20,),
            // ListViewMovie(size: size),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Seettings'),
        ],
        
        currentIndex: providerBody.currentIndex,
        onTap: (index) {
          providerBody.setCurrentIndex(index);
        },
      ),
    );
  }
}