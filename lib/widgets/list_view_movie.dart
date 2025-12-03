import 'package:api_movie/models/now_playing_response.dart';
import 'package:api_movie/providers/movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListViewMovie extends StatelessWidget {
  const ListViewMovie({super.key, required this.size});

  final Size size;

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MovieProvider>(context);
    List<Movie> movies = moviesProvider.movies;
    return SizedBox(
      width: double.infinity,
      height: size.height * .20,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (_, i) => Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              width: 120,
              height: 350,
              //color: Colors.blue,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      width: 120,
                      height: 140,
                      child: FadeInImage(
                        placeholder: AssetImage('assets/no-image.jpg'),
                        image: NetworkImage(movies[i].getFullPosterPath),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Text(
                    movies[i].title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
