import 'package:api_movie/models/now_playing_response.dart';
import 'package:api_movie/providers/movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:provider/provider.dart';

class HomeSwiper extends StatelessWidget {
  const HomeSwiper({super.key, required this.size});
  final Size size;
  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MovieProvider>(context);
    List<Movie> movies = moviesProvider.movies;

    if (moviesProvider.isLoading) {
      return SizedBox(
        width: double.infinity,
        height: size.height * 0.8,
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    return Swiper(
      itemCount: movies.length,
      itemWidth: size.width * 0.8,
      itemHeight: size.height * 0.5,
      autoplay: true,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.all(10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: FadeInImage(
            placeholder: const AssetImage('assets/no-image.jpg'),
            image: NetworkImage(movies[index].getFullPosterPath),
            fit: BoxFit.cover,
          ),
        ),
      ),
      //autoplay: true,
      indicatorLayout: PageIndicatorLayout.SCALE,
      layout: SwiperLayout.STACK,
      onTap: (index) => Navigator.pushNamed(
        context,
        'details',
        arguments: movies[index],
      ),
    );
  }
}
