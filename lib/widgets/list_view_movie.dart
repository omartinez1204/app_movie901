import 'package:flutter/material.dart';

class ListViewMovie extends StatelessWidget {
  const ListViewMovie({super.key, required this.size});

  final Size size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: size.height * .20,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 100,
        itemBuilder: (_, i) => Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 150,
              height: 300,
              color: Colors.blue,
              child: Column(
                children: [
                  Container(
                    width: 150,
                    height: 220,
                    child: const FadeInImage(
                      placeholder: AssetImage('assets/no-image.jpg'),
                      image: AssetImage('assets/forest.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text("Algo interessante"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
