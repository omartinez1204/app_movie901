import 'package:api_movie/models/now_playing_response.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    Movie movie = ModalRoute.of(context)!.settings.arguments as Movie;

    return CustomScrollView(
      slivers: [
        CustomSliverAppBar( movie: movie),
        SliverToBoxAdapter(
          child: Column(
            children: [
              //TODO: Primera linea.
                Row(
                  children: [
                    Column(
                      children: [
                        //Poster
                        Container(
                          height: 150,
                          width: 100,
                          color: Colors.red,
                        ),
                        // puntaje 
                        Row( 
                          children: [
                            Icon(Icons.star_outline, size:30, color: Colors.grey,),
                            SizedBox(width: 5,),
                            Text("8.6", style: TextStyle(fontSize: 18, color: Colors.amber)),
                          ],
                         ),
                         
                      ],
                    ),
                    //TODO: El otro lado

                  ],
                ),
              //TODO: Segunda linea

            ],
          ),
        ),
      ],
    );
  }
}

// ignore: must_be_immutable
class CustomSliverAppBar extends StatelessWidget {

  Movie movie;

  CustomSliverAppBar({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 260,
      //backgroundColor: Colors.white,//TODO: Poner el color primario
      flexibleSpace: Stack(
        fit: StackFit.expand,
        children: [
          // ignore: deprecated_member_use
          Positioned.fill(
            child: Image(
              image: NetworkImage(movie.getFullPosterPath),
              fit: BoxFit.cover,
            ),
          ),
          // ignore: deprecated_member_use
          Container(color: Colors.black.withOpacity(0.2)),
          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              movie.title,// movie.title,
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
        ],
      ),
    );
  }
}
