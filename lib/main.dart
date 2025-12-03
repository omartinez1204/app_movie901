import 'package:api_movie/screens/details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/screen_provider.dart';
import 'package:api_movie/screens/home_screens.dart';
import 'package:api_movie/providers/movie_provider.dart';

void main(){
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers:[
        ChangeNotifierProvider(create: ( _ )=>ScreenProvider() ),
        ChangeNotifierProvider(create: (_)=>MovieProvider(), lazy: false,),
      ],
      child: MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreens(),
      //initialRoute: 'deteails',
      routes: {
        'details': ( _ )=>DetailsScreen(),
      },
      theme: ThemeData(
        
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          elevation: 5,
          backgroundColor: Color.fromARGB(255, 238, 180, 6),
        ),
      ),
    );
  }
}